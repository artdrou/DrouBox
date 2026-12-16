# Testing

## Oracles

- New code is tested against physics and specification, not against
  its own output.
- Code that moves out to drouAudioLib is pinned there, by a verbatim
  copy and a bit-exact test. An effect wrapper that now calls a
  drouAudioLib block keeps its knob-to-parameter mapping tested here.
- A test names what it is checked against.
- A bug fix starts with a test that fails without the fix.

## Running

Host tests (no Daisy SDK; Daisy headers are stubbed in `tests/stubs/`),
Git Bash, MSYS2 GCC:

```bash
export PATH=/c/msys64/ucrt64/bin:$PATH
cmake -B build-tests -G "MinGW Makefiles" -DBUILD_TESTS=ON
cmake --build build-tests -j8 && ctest --test-dir build-tests --output-on-failure
```

Firmware (ARM), when libDaisy and DaisySP are available. They are
expected at `../libDaisy` and `../DaisySP`; elsewhere, pass their paths:

```bash
export PATH="/c/Program Files/DaisyToolchain/bin:$PATH"
cmake -B build -G "Unix Makefiles" -DCMAKE_MAKE_PROGRAM=make \
      -DCMAKE_TOOLCHAIN_FILE=cmake/arm-none-eabi.cmake \
      -DLIBDAISY_DIR=<path> -DDAISYSP_DIR=<path>
cmake --build build --target firmware_multieffect
```

Test totals change; report the number from the run, never from memory.

## Real-time safety

- `EffectBase::Process` and everything it calls run in the audio
  interrupt (48 kHz, 512-sample blocks). They allocate nothing, lock
  nothing, do no I/O and throw nothing.
- `UpdateParameters`, `UpdateUI` and the controls run in the main
  loop. Anything they write that `Process` reads must be safe to read
  mid-update: one aligned 32-bit value, or published as a whole.
