(function () {
  const CLOS = ["CLO-1", "CLO-2", "CLO-3", "CLO-4", "CLO-5", "CLO-6"];
  const $ = (s, r = document) => r.querySelector(s);
  const letter = i => String.fromCharCode(97 + i);

  function questionCard(i) {
    return `
    <div class="q-card" data-q="${i}">
      <h4>Question ${i}</h4>
      <label>Question text</label>
      <input type="text" class="q-text">
      <label>Parts</label>
      <select class="q-parts">
        <option value="0">No parts</option>
        ${[1, 2, 3, 4, 5, 6].map(k => `<option value="${k}">${k}</option>`).join("")}
      </select>
      <div class="parts"></div>
      <div class="row">
        <div><label>CLO</label>
          <select class="q-clo">${CLOS.map(c => `<option>${c}</option>`).join("")}</select></div>
        <div><label>Marks</label>
          <input type="number" class="q-marks" min="0.5" step="0.5"></div>
      </div>
    </div>`;
  }

  function partRow(i) {
    return `
    <div class="part">
      <b>${letter(i)})</b>
      <input type="text" class="p-text" placeholder="Part ${letter(i)} text">
      <input type="number" class="p-marks" min="0.5" step="0.5" placeholder="Marks" style="max-width:110px">
    </div>`;
  }

  function recalc() {
    let grand = 0;
    document.querySelectorAll(".q-card").forEach(c => {
      const pm = [...c.querySelectorAll(".p-marks")];
      const marks = $(".q-marks", c);
      if (pm.length) {
        const s = pm.reduce((a, x) => a + (parseFloat(x.value) || 0), 0);
        marks.value = s || "";
      }
      grand += parseFloat(marks.value) || 0;
    });
    $("#grand").textContent = grand;
  }

  function collect() {
    if (!$("#exam_id").value) throw "Exam select karo";
    const cards = document.querySelectorAll(".q-card");
    if (!cards.length) throw "Pehle questions create karo";
    const out = [];
    cards.forEach(c => {
      const q_no = +c.dataset.q;
      const text = $(".q-text", c).value.trim();
      if (!text) throw `Question ${q_no} ka text likho`;
      const parts = [];
      c.querySelectorAll(".part").forEach((p, i) => {
        const pt = $(".p-text", p).value.trim();
        const pm = parseFloat($(".p-marks", p).value);
        if (!pt || !(pm > 0)) throw `Question ${q_no} part ${letter(i)} complete karo`;
        parts.push({ part: letter(i), text: pt, marks: pm });
      });
      const marks = parts.length
        ? parts.reduce((a, x) => a + x.marks, 0)
        : parseFloat($(".q-marks", c).value);
      if (!(marks > 0)) throw `Question ${q_no} ke marks likho`;
      out.push({ q_no, text, clo: $(".q-clo", c).value, marks, parts });
    });
    return out;
  }

  window.initPaperForm = function () {
    $("#btnCreate").addEventListener("click", () => {
      const n = parseInt($("#total_q").value);
      if (!(n >= 1 && n <= 20)) {
        $("#errJs").textContent = "Questions 1 se 20 ke darmiyan likho";
        return;
      }
      $("#errJs").textContent = "";
      $("#questions").innerHTML = Array.from({ length: n }, (_, i) => questionCard(i + 1)).join("");
      $("#btnSubmit").style.display = "inline-block";
      $("#grandBox").style.display = "block";
      recalc();
    });

    document.addEventListener("change", e => {
      if (!e.target.classList.contains("q-parts")) return;
      const card = e.target.closest(".q-card");
      const k = +e.target.value;
      const marks = $(".q-marks", card);
      $(".parts", card).innerHTML = Array.from({ length: k }, (_, i) => partRow(i)).join("");
      marks.readOnly = k > 0;
      marks.placeholder = k > 0 ? "Parts ka sum" : "";
      marks.value = "";
      recalc();
    });

    document.addEventListener("input", e => {
      if (e.target.matches(".p-marks, .q-marks")) recalc();
    });

    $("#paperForm").addEventListener("submit", e => {
      try {
        $("#questions_json").value = JSON.stringify(collect());
        $("#errJs").textContent = "";
      } catch (err) {
        e.preventDefault();
        $("#errJs").textContent = err;
      }
    });
  };
})();