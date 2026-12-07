import os
import bleach
from datetime import datetime,timedelta
from core.exceptions import *
from werkzeug.security import check_password_hash
from modules.teachers.repository import *
import logging
from sqlalchemy import update
from db.models.orm import StudentSubmission
from db.session import SessionLocal
import json
from pydantic import ValidationError
from core.exceptions import NotFoundError
from modules.teachers.schemas import PaperForm



class TeacherService:


    @staticmethod
    def _format_time(time_obj):
        if isinstance(time_obj,timedelta):
            return (datetime.min + time_obj).time().strftime('%I:%M:%p')
        return time_obj


    @staticmethod
    def authenticate_teacher(email:str,password:str):
        try:
            user=TeacherModel.get_by_email(email)
            if not user or user['role_id'] !=1 or not check_password_hash(user['password'],password):
                logging.warning(f"Invalid credentials: {email}")
                raise BusinessRuleError("Invalid Credentials")

            user_id=user['user_id']
            teacher_obj=TeacherModel.get_by_user_id(user_id)
            if not teacher_obj:
                logging.error(f"Teacher record not found id: {user_id}")
                raise NotFoundError("Record Not found")

            return user,teacher_obj
        except (BusinessRuleError,NotFoundError) :
            raise
        except Exception as e:
            logging.exception(f"Error during authnct tchr service: {str(e)}")
            raise


    @staticmethod
    def teacher_dashboard(user_id:int,teacher_id:int):
        try:
            today=datetime.now().strftime('%A')
            full_schedule=TeacherModel.get_full_schedule(teacher_id)
            if not full_schedule:
                return {
                    "access_denied":True,
                    "message":"No schedule found"
                }

            for row in full_schedule:
                row['start']=TeacherService._format_time(row.get('start'))
                row['end']=TeacherService._format_time(row.get('end'))

            active_notifications=Notifications.get_active_notifications(user_id,'teacher')
            today_schedule=[row for row in full_schedule if row['day_of_week']==today]
            return {
                "access_denied":False,
                "full_schedule":full_schedule,
                "active_notifications":active_notifications,
                "today_name":today,
                "today_schedule":today_schedule
                # "today_list":today_list
            }
        except Exception as e:
            logging.exception(f"Error during tchr dashbd service: {str(e)}")
            raise


    @staticmethod
    def class_attendance(teacher_id:int):
        try:
            today=datetime.now().strftime('%A')
            full_schedule=TeacherModel.get_full_schedule(teacher_id)
            if not full_schedule:
                return {
                    "access_denied":True,
                    "message":"No record found"
                }        

            for row in full_schedule:
                row['start']=TeacherService._format_time(row.get('start'))
                row['end']=TeacherService._format_time(row.get('end'))

            today_list=[row for row in full_schedule if row['day_of_week']==today]
            return {
                "access_denied":False,
                "today_name":today,
                "full_schedule":full_schedule,
                "today_schedule":today_list
            }
        except (NotFoundError) as b:
            logging.error(f"Schedule record not found tchr id: {teacher_id} as: {str(b)}")
            raise
        except Exception as e:
            logging.exception(f"Error during clss attndc serv: {str(e)}")
            raise



    @staticmethod
    def get_class_details(teacher_id:int,section_id:int):
        try:
            if not TeacherModel.is_section_owned_by_teacher(section_id,teacher_id):
                logging.warning(f"Teacher id {teacher_id} try to access unauthorized section id {section_id}")
                raise BusinessRuleError("Unauthorized access")

            structure=TeacherModel.get_class_structure(section_id)
            if not structure:
                raise NotFoundError("No class found")

            return structure
        except (BusinessRuleError,NotFoundError):
            raise
        except Exception as e:
            logging.exception(f"Error during cls strct service: {str(e)}")
            raise


    @staticmethod
    def toggle_upload_status(teacher_id:int,section_id:int,upload_type:str):
        try:
            if not TeacherModel.is_section_owned_by_teacher(section_id,teacher_id):
                raise BusinessRuleError("Unauthorized access to this section")
            
            if upload_type not in ['assignment','quiz']:
                raise ValidationError("Invalid upload type")
                
            TeacherModel.toggle_upload_status(section_id,upload_type)
        except (BusinessRuleError,ValidationError):
            raise
        except Exception as e:
            logging.exception(f"Error during toggle upld stus service: {str(e)}")
            raise


    @staticmethod
    def prepare_attendance_data(teacher_id:int,section_id:int):
        try:
            if not TeacherModel.is_section_owned_by_teacher(section_id,teacher_id):
                raise BusinessRuleError("Unauthorized access to mark attendance")

            meta=TeacherModel.get_attendance_meta(section_id)
            if not meta:
                raise NotFoundError("Attendance metadata not found")

            now=datetime.now()
            end_time_obj=meta['end_time']
            if isinstance(end_time_obj,timedelta):
                end_datetime=datetime.combine(now.date(),datetime.min.time())+end_time_obj
            else:
                end_datetime=datetime.combine(now.date(),end_time_obj)

            timeout_limit=end_datetime+timedelta(hours=3)
            if now>timeout_limit:
                raise BusinessRuleError("Attendance time out!")    

            students=TeacherModel.get_student_list_for_attendance(section_id, meta['course_id'])
            lecture_info=TeacherModel.get_lecture_no(meta['course_schedule_id'])
            lecture_no=(lecture_info['total_lectures'] or 0) + 1
            today=datetime.now().strftime('%A')
            today_date=datetime.now().strftime('%Y-%m-%d')
            already_marked=TeacherModel.check_attendance_marked(meta['course_schedule_id'],today_date)

            return{
                "course_name":meta['course_name'],
                "meta": meta,
                "students":students,
                "lecture_no":lecture_no,
                "today":today,
                "attendance_date":today_date,
                "already_marked":already_marked
            }
        except (BusinessRuleError,NotFoundError):
            raise
        except Exception as e:
            logging.exception(f"Error during prpar atndnc service: {str(e)}")
            raise


    @staticmethod
    def submit_attendance(teacher_id:int,section_id:int,date_str:str,form_data:dict):
        try:
            if not TeacherModel.is_section_owned_by_teacher(section_id,teacher_id):
                raise BusinessRuleError("Unauthorized access")

            meta=TeacherModel.get_attendance_meta(section_id)
            sched_id=meta['course_schedule_id']
            course_id=meta['course_id']
            semester=meta['semester']
            
            try:
                att_date=datetime.strptime(date_str,'%Y-%m-%d').date()
            except ValueError:
                raise ValidationError("Invalid date format")

            if TeacherModel.check_attendance_marked(sched_id,att_date):
                raise BusinessRuleError("Attendance is already marked for this date.")

            students=TeacherModel.get_student_list_for_attendance(section_id,course_id)
            bulk_data=[]
            
            for st in students:
                sc_id=st['student_course_id']
                sid=st['student_id']
                status=form_data.get(f"status_{sc_id}")
                bulk_data.append((sc_id,sched_id,att_date,status,sid))

            if bulk_data:
                TeacherModel.save_bulk_attendance(bulk_data)
                TeacherModel.save_course_attendance_log(teacher_id,course_id,sched_id,att_date,semester,bulk_data)
                
        except (BusinessRuleError,ValidationError):
            raise
        except Exception as e:
            logging.exception(f"Error during sbmt attndnce service: {str(e)}")
            raise


    @staticmethod
    def get_fyp_groups_data(teacher_id:int):
        try:
            return TeacherModel.get_fyp_groups(teacher_id)
        except Exception as e:
            logging.exception(f"Error during get fyp grps service: {str(e)}")
            raise


    @staticmethod
    def manage_fyp_status(teacher_id:int,fyp_id:int,status:str):
        try:
            valid_statuses=['Approved','Rejected','In Progress','Completed']
            if status not in valid_statuses:
                raise ValidationError("Invalid status provided")
            
            
            TeacherModel.update_fyp_status(fyp_id,status,teacher_id)
        except ValidationError:
            raise
        except Exception as e:
            logging.exception(f"Error during mang fyp status service: {str(e)}")
            raise


    @staticmethod
    def send_fyp_message(teacher_id:int,fyp_id:int,message:str):
        try:
            msg_clean=bleach.clean(message.strip(),tags=[])
            if not msg_clean:
                raise ValidationError("Message cannot be empty")
                
            TeacherModel.add_fyp_message(fyp_id,teacher_id,msg_clean)
        except ValidationError:
            raise
        except Exception as e:
            logging.exception(f"Error during send fyp message service: {str(e)}")
            raise


    @staticmethod
    def get_submissions(teacher_id:int,section_id:int,sub_type:str):
        try:
            if not TeacherModel.is_section_owned_by_teacher(section_id,teacher_id):
                raise BusinessRuleError("Unauthorized access to submissions")
                
            if sub_type not in ['assignment','quiz']:
                raise ValidationError("Invalid submission type")
                
            subs, meta=TeacherModel.get_submissions_by_type(section_id,sub_type)
            return subs,meta
        except (BusinessRuleError,ValidationError):
            raise
        except Exception as e:
            logging.exception(f"Error during get submissions service: {str(e)}")
            raise


    @staticmethod
    def grade_submission(teacher_id:int,section_id:int,sub_id:int,marks:int,total:int,sub_type:str):
        try:
            if not TeacherModel.is_section_owned_by_teacher(section_id,teacher_id):
                raise BusinessRuleError("Unauthorized grading attempt")
                
            if marks < 0 or total <= 0 or marks > total:
                raise ValidationError("Invalid marks or total marks")
                
            TeacherModel.update_submission_marks(sub_id,marks,section_id,total,sub_type)
        except (BusinessRuleError,ValidationError):
            raise
        except Exception as e:
            logging.exception(f"Error during grade submission service: {str(e)}")
            raise


    @staticmethod
    def set_submission_status(teacher_id:int,section_id:int,sub_id:int,status:str,sub_type:str):
        if not TeacherModel.is_section_owned_by_teacher(section_id,teacher_id):
            raise BusinessRuleError("Unauthorized status attempt")
            
        valid=['Best','Average','Worst']
        if status not in valid:
            raise ValidationError("Invalid status")

        session=SessionLocal()
        try:
            result=session.execute(update(StudentSubmission)
                            .where(StudentSubmission.submission_id==sub_id,
                                StudentSubmission.section_id==section_id,
                                StudentSubmission.submission_type==sub_type,
                                StudentSubmission.is_deleted.is_(False),)
                            .values(submission_status=status))
            if result.rowcount==0:
                raise NotFoundError("Submission not found for this section")

            session.commit()
        except (BusinessRuleError,ValidationError):
            session.rollback()
            raise
        except Exception as e:
            logging.exception(f"Error during set submission status: {str(e)}")
            session.rollback()
            raise
        finally:
            session.close()



    


    @staticmethod
    def get_generate_result_data(teacher_id:int,section_id:int):
        try:
            if not TeacherModel.is_section_owned_by_teacher(section_id,teacher_id):
                raise BusinessRuleError("Unauthorized access to grading data")

            meta=TeacherModel.get_attendance_meta(section_id)
            if not meta:
                raise NotFoundError("Class not found")

            students=TeacherModel.get_grading_data(meta['course_id'],section_id)
            return students,meta  
        except (BusinessRuleError,NotFoundError):
            raise
        except Exception as e:
            logging.exception(f"Error during get grading students service: {str(e)}")
            raise


    @staticmethod
    def _grade(total:int):
        if total>=85: return 'A',4.0
        if total>=80: return 'A-',3.7
        if total>=75: return 'B+',3.3
        if total>=70: return 'B',3.0
        if total>=65: return 'B-',2.7
        if total>=60: return 'C+',2.3
        if total>=55: return 'C',2.0
        if total>=50: return 'C-',1.7

        return 'F',0.0


    @staticmethod
    def submit_bulk_results(teacher_id:int,section_id:int,form_data:dict):
        try:
            if not TeacherModel.is_section_owned_by_teacher(section_id,teacher_id):
                raise BusinessRuleError("Unauthorized attempt to save grade")

            meta=TeacherModel.get_attendance_meta(section_id)
            if not meta:
                raise NotFoundError("Class not found")
            
            course_id=meta['course_id']
            semester=meta['semester']
            students=TeacherModel.get_grading_data(course_id,section_id)
            prepared=[]
            for st in students:
                sid=st['student_id']
                if f"sessional_{sid}" not in form_data:
                    continue
                try:
                    sessional=int(form_data.get(f"sessional_{sid}") or 0)
                    mids=int(form_data.get(f"mids_{sid}") or 0)
                    final=int(form_data.get(f"final_{sid}") or 0)  
                except ValueError:
                    raise ValidationError("Marks must be 0 to 100")

                if not 0<=sessional<=20:
                    raise BusinessRuleError("Sessional marks must be between 1 to 20")
                if not 0<=mids<=30:
                    raise BusinessRuleError("Mids marks must be between 1 to 30")
                if not 0<=final<=50:
                    raise BusinessRuleError("Final marks must be between 1 to 50")
                
                total=sessional+mids+final
                grade,gpa=TeacherService._grade(total)
                prepared.append((sid,{
                    'total':total,
                    'grade':grade,
                    'gpa':gpa,
                    'status':'Pass' if grade != 'F' else 'Fail',
                    'sessional':sessional,
                    'mids':mids,
                    'final':final
                }))
            if not prepared:
                raise ValidationError("No result data found")
                
            
            TeacherModel.process_bulk_results(section_id,course_id,semester,prepared)
                # TeacherModel.process_student_result(sid,section_id,course_id,semester,data)
        except (BusinessRuleError,ValidationError):
            raise
        except Exception as e:
            logging.exception(f"Error during sbmt stdnt grde service: {str(e)}")
            raise


    @staticmethod
    def submit_complaint(user_id:int,title:str,description:str):
        try:
            title_clean=bleach.clean(title.strip(),tags=[])
            desc_clean=bleach.clean(description.strip(),tags=[])
            
            if not title_clean or not desc_clean:
                raise ValidationError("Title and description cannot be empty")
                
            if len(title_clean) > 200:
                raise ValidationError("Title is too long")
                
            TeacherModel.insert_complaint_suggestion(title_clean,desc_clean,user_id)
        except ValidationError:
            raise
        except Exception as e:
            logging.exception(f"Error during sbmt complnt service: {str(e)}")
            raise   



    @staticmethod
    def assign_courses(teacher_id):
        try:
            courses_data=TeacherPaperRepository.get_assigned_courses(teacher_id)
            if not courses_data:
                raise NotFoundError("No data found")

            return courses_data
        except Exception as e:
            logging.exception(f"during assgn crses service: {str(e)}")
            raise



    @staticmethod
    def get_form_data(teacher_id:int,course_id:int):
        if not TeacherPaperRepository.is_course_assigned(teacher_id,course_id):
            raise PermissionError("Ye course aap ko assign nahi hai")
        course=TeacherPaperRepository.get_course_info(course_id)
        if not course:
            raise NotFoundError("Course not found")
        exams=TeacherPaperRepository.get_available_exams(teacher_id,course_id)
        return course,exams

    

    @staticmethod
    def create_paper(teacher_id:int,course_id:int,exam_id:int,questions_json:str):
        if not TeacherPaperRepository.is_course_assigned(teacher_id,course_id):
            raise PermissionError("This course is not assign to you")

        try:
            data=PaperForm(exam_id=exam_id,questions=json.loads(questions_json))
        except json.JSONDecodeError:
            raise ValueError("Invalid Data")
        except ValidationError as e:
            msg=e.errors()[0].get("msg","Invalid data")
            raise ValueError(msg.replace("Value error, ",""))

        allowed={e["exam_id"] for e in TeacherPaperRepository.get_available_exams(teacher_id,course_id)}
        if data.exam_id not in allowed:
            raise ValueError("Paper already generated")

        questions=[q.model_dump() for q in data.questions]
        total=round(sum(q["marks"] for q in questions),2)
        return TeacherPaperRepository.create_paper(teacher_id,course_id,data.exam_id,questions,total)


    @staticmethod
    def get_created_papers(teacher_id:int,course_id:int):
        if course_id and not TeacherPaperRepository.is_course_assigned(teacher_id,course_id):
                    raise PermissionError("This course is not assign to you")
        try:
            generated_paper=TeacherPaperRepository.get_teacher_papers(teacher_id,course_id)
            return generated_paper
        except Exception as e:
            logging.exception(f"during gt crtd pap(service): {str(e)}")
            raise
