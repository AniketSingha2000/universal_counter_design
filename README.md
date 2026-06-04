# Universal Counter using Verilog HDL

## Overview

This project implements a **Universal Counter** in **Verilog HDL** capable of operating as **MOD-2, MOD-4, MOD-8, and MOD-16 counter** based on the selected control mode. The design uses a clock-driven internal counter and provides different counter outputs depending on the selected mode.

The counter functionality is verified through simulation and waveform analysis.

## Features

* **MOD-2 Counter**
* **MOD-4 Counter**
* **MOD-8 Counter**
* **MOD-16 Counter**
* **Clock Enable (`enb`) Support**
* **Reset (`rst`) Functionality**
* **Mode Selection using 2-bit Control Input**

## Mode Selection

| Mode | Counter Type   | Output           |
| ---- | -------------- | ---------------- |
| `00` | MOD-2 Counter  | `mod_2_counter`  |
| `01` | MOD-4 Counter  | `mod_4_counter`  |
| `10` | MOD-8 Counter  | `mod_8_counter`  |
| `11` | MOD-16 Counter | `mod_16_counter` |

## Inputs and Outputs

### Inputs

* `clk` → Clock signal
* `rst` → Reset signal
* `enb` → Enable signal for counting
* `mode[1:0]` → Counter mode selection

### Outputs

* `mod_2_counter` → 1-bit MOD-2 counter output
* `mod_4_counter` → 2-bit MOD-4 counter output
* `mod_8_counter` → 3-bit MOD-8 counter output
* `mod_16_counter` → 4-bit MOD-16 counter output

## Working Principle

An internal 4-bit counter increments on every positive edge of the clock when the **enable signal (`enb`)** is active.

Based on the selected **mode**, different portions of the internal counter are assigned to outputs:

* **MOD-2** → Uses bit `[0]`
* **MOD-4** → Uses bits `[1:0]`
* **MOD-8** → Uses bits `[2:0]`
* **MOD-16** → Uses bits `[3:0]`

## Files Included

* `design.v` → Universal Counter Verilog design
* `testbench.v` → Testbench for simulation and verification

## Simulation

The Universal Counter was verified using simulation and waveform analysis to confirm correct counting behavior across all operating modes.

## Applications

* Frequency Division
* Digital Timing Systems
* Event Counters
* Embedded Systems
* FPGA and Digital Logic Design

## Author

**Aniket Singha**
