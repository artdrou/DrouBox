---
paths:
  - "lib/**"
  - "firmware/**"
---

# Code comments

- Public classes and functions in `lib/include/` get a Doxygen `///`
  comment: `@brief`, a `@param` per parameter, `@returns` unless void.
- Knob mappings state both ends and the curve: `0..1 -> 1..300, power
  1.75`. Physical parameters state their unit (Hz, s, dB, linear gain).
- Say which context runs a function when it matters: audio interrupt
  or main loop.
- Hardware code names the pin or peripheral it uses, as in
  `firmware/common/controlConfig.h`.
- Smoothing coefficients state their alpha and what it means.
- A comment says why, not what. No commented-out code. English only.
