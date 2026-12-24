# Traffic Light Controller Using Verilog

## Overview
A six-state traffic light controller designed using Verilog HDL and a Finite State Machine (FSM).

The design uses a clock-driven counter to control state transitions and an asynchronous active-high reset.

## Features
- Six-state FSM implementation.
- Counter-based timing control.
- Asynchronous reset.
- Combinational output logic.
- Verilog testbench simulation.
- Waveform analysis using GTKWave.

## State Sequence

S0 → S1 → S2 → S3 → S4 → S5 → S0

## Timing Configuration

| States | Duration |
|---|---|
| S0, S3 | 15 clock cycles |
| S1, S2, S4, S5 | 3 clock cycles |

## Traffic Light Outputs

| State | Output |
|---|---|
| S0 | 000001 |
| S1 | 000010 |
| S2 | 000100 |
| S3 | 001100 |
| S4 | 010100 |
| S5 | 100100 |

## Tools Used
- Verilog HDL
- Visual Studio Code
- Icarus Verilog
- GTKWave

## Running the Simulation

Compile the design and testbench:

```bash
iverilog -g2012 -o simulations/traffic_sim.vvp Traffic_Light_Time.v tb_Traffic_Light_Time.v
```

Run the simulation:

```bash
vvp simulations/traffic_sim.vvp
```

## Simulation Results

The design was simulated using Icarus Verilog, and its waveform was examined using GTKWave.

The waveform displays clock, reset, state, counter and traffic light output signals.

## Author
Unnati Agarwal