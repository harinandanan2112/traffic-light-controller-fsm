# 🚦 Traffic Light Controller (Moore FSM)

A Traffic Light Controller implemented using a **Moore Finite State Machine (FSM)** in **Verilog HDL**.

## Features

- Moore FSM architecture
- Highway priority
- Side-road vehicle detection
- Verilog RTL implementation
- Verified using a testbench in Vivado

## Inputs

- clk
- reset
- car

## Outputs

- hg, hy, hr
- sg, sy, sr

## Project Structure

```
traffic-light-controller-fsm/
├── rtl/
├── tb/
├── docs/
└── README.md
```

## Simulation

✔ Reset verified

✔ State transitions verified

✔ Traffic light sequence verified

## Future Improvements

- Timer-based traffic lights
- Pedestrian crossing
- Emergency vehicle support