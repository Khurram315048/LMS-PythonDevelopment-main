import pytest

from core import rate_limiter


def test_otp_ip_limit_does_not_consume_email_quota(monkeypatch):
    increments = []

    def fake_incr(key, window):
        increments.append(key)
        if key.startswith("otp_ip:"):
            return rate_limiter.OTP_PER_IP + 1, 120
        return 1, 120

    monkeypatch.setattr(rate_limiter, "_peek", lambda key: (0, 0))
    monkeypatch.setattr(rate_limiter, "_incr", fake_incr)

    with pytest.raises(rate_limiter.TooManyAttempts):
        rate_limiter.check_otp_send("user@example.com", "192.0.2.1")

    assert increments == ["otp_ip:192.0.2.1"]


def test_memory_fallback_prunes_expired_entries_periodically(monkeypatch):
    rate_limiter._mem.clear()
    monkeypatch.setattr(rate_limiter, "_mem_cleanup_at", 0, raising=False)
    now = [1000.0]
    monkeypatch.setattr(rate_limiter.time, "time", lambda: now[0])

    try:
        rate_limiter._mem_incr("expired", 1)
        now[0] += 61

        rate_limiter._mem_peek("unrelated")

        assert "expired" not in rate_limiter._mem
    finally:
        rate_limiter._mem.clear()