"""Loading of the RhizoGrid filter resistors by the ADS1256 differential input."""


def reading_fraction(adc_input_ohm, series_ohm=33_000):
    """Fraction of the true differential voltage that reaches the converter (one resistor per leg)."""
    return adc_input_ohm / (adc_input_ohm + 2 * series_ohm)


BUFFER_OFF = 150_000     # PGA 1, datasheet typical
BUFFER_ON = 80_000_000   # datasheet typical at low data rates
