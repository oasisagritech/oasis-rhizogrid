# RhizoGrid · Root-Zone Soil-Potential Array

**Concept (TRL 2)** · Four-depth voltage logger: software checked on synthetic data only ([checks and limits](SOFTWARE-EVIDENCE.md)). No physical build, real data or field trial yet.

Crops & Water · Plant Bio-Signals & Physiology · Concept

Stage: Concept (TRL 2). Literature basis, parts list and test protocol published; next milestone is a bench build.

Four probes record soil voltage differences down the root zone during irrigation. Paired plots test whether the depth profile changes after a recorded biochar application.

[Project page](https://oasisagritech.org/products/rhizogrid/) · [Orchard study](https://oasisagritech.org/studies/orchard-plant-signals/)

## Measurement and evidence

Wetting, ion transport, oxygen availability and microbial metabolism change the electrical environment of soil. Identical electrodes at different locations report mixed potential differences. They cannot separate roots, fungi, salt junction potentials or electrode drift. To measure redox potential add an independent platinum electrode and reference half-cell, record temperature and convert to a stated reference scale. Mycorrhizal activity is an exploratory interpretation requiring independent colonization assays. Water flow itself produces soil potentials (streaming potentials), which is the first explanation to rule out. [Husson, Redox potential and pH as drivers of soil/plant/microorganism systems](https://link.springer.com/article/10.1007/s11104-012-1429-7)

## Paired measurements

[PyroEye](https://github.com/oasisagritech/oasis-pyroeye) supplies kiln batch and production history. Join batch mass and application depth to the plot record. [SalinityEye](https://github.com/oasisagritech/oasis-salinityeye) supplies independently checked pore-water or extract EC, with the sampling method retained. Paired kit readings are covariates. Use the independent references below for validation.

## Parts and cost

Owner target / estimated from common parts, bench check pending. Target $80–130 USD. Itemized planning estimate $97 per node, excluding freight, tax, reference meters used only for validation and paired Oasis kits. Local quotes and component characterization are pending.

| Part | Spec/Model | Qty | Est. unit USD | Sourcing notes |
| --- | --- | --- | --- | --- |
| Logger | ESP32-S3 DevKitC-1 | 1 | 8 | Choose a board with the named pins exposed |
| Storage | 3.3 V SPI microSD socket and 16 GB FAT32 card | 1 | 5 | Use a non-level-shifting socket |
| Clock | DS3231 and matching backup cell | 1 | 3 | 3.3 V pull-ups; use a non-charging holder for a primary cell |
| Housing | Shaded gasketed box with glands, wire, connectors and passives | 1 | 5 | Local electrical supplier; check sealing after drilling |
| Probes | Pairs of identical graphite rods, epoxy, marked tube and cable | 4 | 2 | Seal the conductor joints above the exposed graphite |
| Converter | ADS1256 module with 7.68 MHz clock and 2.500 V reference | 1 | 14 | 3.3 V logic, 5 V analog |
| Input board | Two MCP6004 with bias resistors and RC networks | 1 | 5 | Eight high-impedance followers |
| Soil temperature | Potted 10 kΩ B3950 NTC and 10 kΩ divider | 1 | 2 | Install at 25 cm |
| EC reference | Handheld AC conductivity meter and standards | 1 | 12 | Share the meter after checking calibration |
| Solar supply | 10 W panel, 1S LiFePO4 solar charger, protected 6 Ah cell, 5 V boost and fuse | 1 | 34 | Battery supplier; log charge and shade temperature |
| Midpoint buffer | MCP6001 rail-to-rail buffer | 1 | 1 | 5 V supply |

## Wiring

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

## Offline acquisition

Use the Arduino IDE with **esp32 by Espressif Systems 3.x**, board ESP32S3 Dev Module, and install RTClib with its Adafruit BusIO dependency. Wire the named GPIOs and format the card FAT32. Open `firmware/rhizogrid/rhizogrid.ino` and upload. Use 115200 baud on USB. During the first eight seconds after reset send the current UTC Unix time in seconds with newline from a synchronized local computer. On later starts the backup clock supplies UTC. A fresh numbered CSV file opens each boot. The first column is UTC milliseconds anchored to a clock tick and advanced with the monotonic timer. Compare against the same offline master before and after each deployment. Store node ID, run filename, plot, plant and clock offsets together. Join other kits by corrected UTC and plant ID. Read the SD card on a local computer. No Wi-Fi setup, account or subscription is needed.

Acquire each depth nominally 20 times/s with independent per-channel timestamps. For 0.01–1 Hz analysis use contiguous 10 min segments, detrend linearly, apply an offline fourth-order 0.01–1 Hz Butterworth bandpass forward and backward, and discard the first and last 100 s. Use raw potentials separately for front arrival and long-term offsets. Join handheld EC by sample time and plot. Size battery from measured Wh/day: usable storage target ≥2 days, daily panel yield ≥1.3× measured demand. Log recovery after two overcast days.

## Bench and field tests

1. Soak all rods together in the same solution overnight. Log 1 h in a common bath, then exchange leads. Require paired drift <2 mV/h. Inject known ±20 mV through 10 kΩ and 100 kΩ; report loading at each impedance. Exclude channels with >10% attenuation at the measured soil source impedance.

2. Install in six paired plots in randomized order, untreated vs one locally approved biochar rate (trial setting 1% dry mass in top 20 cm). Record dry mass, depth, feedstock, batch and mixing date. Include plant-free containers of the same soil and a disconnected dummy. Settle for 48 h.

3. Apply the same measured fresh irrigation depth (10 mm) to each plot. Record pump on/off, wetting front from independent moisture probes at all four depths, soil temperature and pore-water EC before, at 1 h and at 24 h. Repeat on three days after drainage. In separate lined containers repeat with measured saline water; collect drainate.

4. Compare arrival of voltage changes above three baseline MADs for ≥60 s against independent front arrival. Summarize lag per plot and depth. Reject depth tracking if lead order is no better than permuting depth labels. Measure matched pH and platinum/reference Eh if interpreting redox. Compare root microscopy from amended and untreated plots before describing any fungal association.

## Known limitations

Dissimilar metals, graphite surface films, junction corrosion, moisture, pH, pump grounds and solar charger switching shift baselines. A common wetting pulse can synchronize all channels. The 24-bit word length gives no guarantee of µV accuracy.

## Repository contents

- `BOM.csv`: parts with planning prices in USD
- `hardware/wiring.md`: connections
- `firmware/`: starter sketches, compiled on GitHub at every change; never run on hardware
- `protocol/validation.md`: bench and field tests, with pass criteria
- `sim/`: arithmetic model checks and a firmware type check (`python -m pytest -q sim`)
- `sample_data/schema.csv`: column header only; no observations exist

## What the design check found

The first draft left the converter's input buffer off. Its input resistance is then about 150 kΩ, which with the 33 kΩ filter resistor in each leg would have read about 30% low. The sketch now turns the buffer on. `sim/model.py` shows the difference. The subtitle no longer says mycorrhizal, because two graphite rods cannot see fungi.

## References

1. Husson O (2012). Redox potential (Eh) and pH as drivers of soil/plant/microorganism systems: a transdisciplinary overview pointing to integrative opportunities for agronomy. *Plant and Soil*. https://doi.org/10.1007/s11104-012-1429-7
2. Voytek EB, Barnard HR, Jougnot D, Singha K (2019). Transpiration‐ and precipitation‐induced subsurface water flow observed using the self‐potential method. *Hydrological Processes*. https://doi.org/10.1002/hyp.13453
3. Jougnot D, Linde N, Revil A, Doussan C (2012). Derivation of Soil‐Specific Streaming Potential Electrical Parameters from Hydrodynamic Characteristics of Partially Saturated Soils. *Vadose Zone Journal*. https://doi.org/10.2136/vzj2011.0086
4. Dumont M, Takver X, Jarecke KM, Yilangai R, Slater L, Graham EB, Barnard HR, Sullivan PL, Singha K (2026). Self‐ and Electrodic‐Potential Response to Hydrological and Biogeochemical Processes in the Soil‐Tree Continuum. *Journal of Geophysical Research: Biogeosciences*. https://doi.org/10.1029/2025jg009375

## Cite
Haddad H. (2026). RhizoGrid v0.2.0 [Software]. Oasis Agritech. https://doi.org/10.5281/zenodo.25200729

## Use of AI

Much of this repository (code, designs and documentation) was produced with generative AI tools, including Anthropic's Claude, OpenAI Codex and Google Gemini, under the direction of the author. Check anything here before you rely on it. See [AI-USE.md](.github/AI-USE.md) and [how generative AI was used](https://oasisagritech.org/pricing/#ai).

[`okh.toml`](okh.toml) lists where the parts list, build instructions and design files are, in the machine-readable Open Know-How format, so that open hardware search engines and reviewers (for example under DIN SPEC 3105) can find them.

## License

Software: MIT (`LICENSE`). Hardware design: CERN-OHL-P-2.0 (`LICENSE-HARDWARE.txt`). Documentation and data: CC BY 4.0 (`LICENSE-DOCS.txt`).

The [`LICENSES/`](LICENSES/) folder and [`REUSE.toml`](REUSE.toml) record which licence covers each file, in the machine-readable [REUSE](https://reuse.software/) format. Security problems: see [SECURITY.md](.github/SECURITY.md). Contributions: see [CONTRIBUTING.md](.github/CONTRIBUTING.md).

## 3D-printable parts

OpenSCAD source and STL files are in [`hardware/3d/`](hardware/3d/). [Turn them in 3D](https://oasisagritech.org/designs/rhizogrid/). CAD only: not yet sliced, printed or fit-checked.
