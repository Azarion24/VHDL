# Counter Up/Down VHDL Module

This VHDL code implements an 8-bit up/down counter with control signals for reset, enable, direction, and set. The counter can count up or down based on the `DIR` signal, reset to `0` asynchronously, or load a specific value from input `X` when `SET` is active. The output `Y` represents the current counter value.

## Entity Ports
- **RESET**: Asynchronous reset.
- **CLK**: Clock signal.
- **EN**: Enable signal.
- **DIR**: Direction control (`1` for up, `0` for down).
- **SET**: Load input `X` into the counter.
- **X**: 8-bit input value.
- **Y**: 8-bit output value.

## Behavior
- On `RESET = '1'`, the counter resets to `0`.
- On the rising edge of `CLK`:
  - If `EN = '1'`:
    - If `SET = '1'`, the counter loads the value of `X`.
    - If `SET = '0'`, the counter counts up or down based on `DIR`.
      - Counts up if `DIR = '1'`, wrapping from `255` to `0`.
      - Counts down if `DIR = '0'`, wrapping from `0` to `255`.
- The output `Y` reflects the current counter value.
