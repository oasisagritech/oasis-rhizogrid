# Wiring and installation

```
ESP32-S3 DevKitC-1      Connection
5V / GND                Regulated 5 V input / common return
3V3                     RTC and SD logic, I²C sensors
GPIO8 / GPIO9           SDA / SCL, 4.7 kΩ pull-ups to 3.3 V total
GPIO12 / 11 / 13 / 10   SD SCK / MOSI / MISO / CS
DS3231                  I²C 0x68, VBAT to backup cell
GPIO18 / 7 / 14 / 15    ADS1256 SCLK / DIN / DOUT / CS
GPIO21                  ADS1256 DRDY (active low)
ADS1256                 CLKIN 7.68 MHz; RESET and SYNC high to DVDD
ADS1256                 AVDD 5 V; DVDD 3.3 V; common analog/digital ground
ADS1256                 VREFP−VREFN = 2.500 V, PGA 1, input buffer ON (inputs must stay between 0 and 3.0 V)
```

Install one graphite rod at each of 10, 25, 40 and 60 cm. Place four matching return rods in a parallel cluster at 10 cm, 30 cm laterally from the profile. Label each dedicated pair; the first pair is the lateral control. Equal exposed lengths 20 mm. Each rod → 1 MΩ to common buffered 2.50 V midpoint and MCP6004 follower input. Use 10 MΩ in place of 1 MΩ if loading tests require it; record value. Midpoint from 5 V divider 10 kΩ/10 kΩ with 10 µF bypass and dedicated buffer. Power input buffers at 5 V. Each follower → 33 kΩ → ADC pin with 1 µF to analog ground (4.8 Hz pole). Wire depth pairs to AIN0/1, 2/3, 4/5, 6/7, deep or test rod positive. GPIO4 soil NTC divider as for TurgorClip (10 kΩ to 3.3 V, bead to ground). AC EC meter used on separately collected samples; join by UTC and plot ID. Panel → charge controller → fused protected cell → regulated 5 V → logger.

Decouple each board locally with 100 nF and 10 µF. In saline conditions use sealed cable entries, drip loops and a shaded white outer shield. Rinse salt from the exterior with fresh water after disconnecting power. Keep exposed sensing surfaces and pressure ports clear of coating. Measure enclosure temperature and supply voltage at midday; suspend logging outside component ratings. Use the unit unplugged from mains during physiological measurements.

[ADS1256 input and multiplexer specifications](https://www.ti.com/product/ADS1256)
