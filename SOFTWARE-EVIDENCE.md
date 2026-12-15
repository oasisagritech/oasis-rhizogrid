# RhizoGrid · software checks

15 December 2026 · Stage: Concept (TRL 2). These are software checks on synthetic data, not a hardware or field result.

**Tested function** — Four-depth voltage logger. All inputs are synthetic.

## Result

5 automated tests passed. The original sketch failed a register-length check. Restoring the two missing ADS1256 configuration bytes allowed all four pairs to log signed values across five scans. The desktop build runs the actual setup and loop functions with synthetic peripheral responses and a virtual clock. Hardware throughput, analog behavior and board toolchain compatibility remain unverified.

## Repeat the run

Run from this project directory using Python 3.13 and pytest. Use NumPy for sensor models and signal simulations, Pillow for AquaGreen, Node.js for browser parity and Drumline, and a C++17 compiler for firmware replay. The combined package includes the tested versions.

```
python -m pytest -q
python sim/host/replay.py synthetic
```

## Evidence still needed

Verify converter settings and settling on hardware, then compare soil voltage with independent moisture and EC.

Base revision before this release: [c26354418d](https://github.com/oasisagritech/oasis-rhizogrid/commit/c26354418d642e4712450e013b47f1e18414ef5f). See [test log](software-evidence/run.txt).
