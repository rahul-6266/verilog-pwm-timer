# verilog-pwm-timer

Synthesizable, parameterized **PWM Generator** IP core in Verilog with configurable bit-width resolution and duty cycle control.

## Modules
- `rtl/pwm_gen.v` — Parameterized PWM generator (`WIDTH`)
- `tb/tb_pwm_gen.v` — Self-checking duty-cycle measurement testbench

## Simulation (Icarus Verilog)

```bash
iverilog -g2012 -Wall -o sim.vvp rtl/pwm_gen.v tb/tb_pwm_gen.v
vvp sim.vvp
```

## License
MIT
