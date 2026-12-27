# RhizoGrid: 3D-printable parts

Logger box and probe segments for four depths. Each collar holds a pair of 6 mm graphite rods on a 20 mm stake at its marked depth. Seal the wire joints with epoxy.

**Status:** CAD available: drafted in OpenSCAD and rendered to STL. Not sliced, printed or fit-checked.

Source: `rhizogrid.scad` (OpenSCAD 2021.01 or later). Board and sensor sizes are nominal: measure yours and edit the source before printing.

| File | Size X × Y × Z (mm) | Solid volume, before (cm³) | Revision 3 (cm³) | Saved |
|---|---|---|---|---|
| `stl/box-base.stl` | 141.8 × 108.8 × 40.4 | 78.3 | 74.1 | 5% |
| `stl/box-lid.stl` | 141.8 × 108.8 × 5.35 | 33.0 | 32.8 | 1% |
| `stl/probe-collar.stl` | 50 × 28 × 16 | 8.4 | 6.2 | 26% |
| `stl/stake-cap.stl` | 26 × 26 × 14 | 3.7 | 3.6 | 2% |
| **All** | | 123.3 | 116.7 | 5% |

**Revision 3 (2026-12-18).** Logger box: the lid-post ears now end in a 55-degree corbel instead of running to the bed, with the shared revision 3 soft edges (rbox_soft, post_ear); lid softened. Probe collar: a 2.4 mm ring on the stake with a set-screw pad, two rod bosses joined by filleted webs and tapered above the rod sockets, on a thin foot flange. Stake cap: chamfered foot, softened rim and shallow grip flutes. Hole sizes and positions, seats, fits and overall sizes are unchanged (checked with `parts_check.json` and the shared checker); about 5% less plastic overall. Status is unchanged: CAD only, not sliced or printed.

## Printing

- Stage 1, bench and demo: PLA+, indoors only. It softens at about 55–60 °C: never outdoors or in a barn, and never left in a parked vehicle or closed trunk in a warm climate.
- Stage 2, field trial, once the geometry is settled: ASA for sun and barns, or PETG for shade. Set `material_profile` to `ASA_FIELD` or `PETG_FIELD` and export again; the STL files are `PLA_BENCH`.
- Guide: https://oasisagritech.org/designs/print-guide/

3D view: https://oasisagritech.org/designs/rhizogrid/

Licence: CERN-OHL-P-2.0 (hardware).
