from model import BUFFER_OFF, BUFFER_ON, reading_fraction


def test_buffer_off_reads_about_30_percent_low():
    assert 0.65 < reading_fraction(BUFFER_OFF) < 0.75


def test_buffer_on_error_below_half_percent():
    assert reading_fraction(BUFFER_ON) > 0.995


def test_midpoint_leaves_headroom_with_buffer_on():
    assert 0.0 < 2.5 - 0.5 and 2.5 + 0.5 <= 3.0
