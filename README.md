# Mini-SoC Integration Using Verilog HDL

## Overview
This project implements a simple Mini-System-on-Chip (Mini-SoC) using Verilog HDL. It integrates a 4-bit counter, a 2-bit ALU, and a 2:1 multiplexer.

## Architecture

The Mini-SoC consists of three main modules:

- **4-bit Counter:** Increments on every rising clock edge and supports asynchronous active-high reset.
- **2-bit ALU:** Performs addition and subtraction based on the ALU select signal.
- **2:1 Multiplexer:** Selects either the upper two counter bits or the ALU result.

## Project Structure

- `counter.v` – Counter RTL
- `alu.v` – Arithmetic Logic Unit
- `mux2x1.v` – 2:1 Multiplexer
- `mini_soc.v` – Top-level integration module
- `mini_soc_tb.v` – Testbench
- `run.sh` – Simulation script

## Tools Used

- Verilog HDL
- Verilator 5.038
- GTKWave 3.3.104
- Ubuntu Linux

## Simulation

Run the following commands:

```bash
chmod +x run.sh
./run.sh
```

The script compiles the RTL, runs the testbench, generates a VCD waveform, and opens GTKWave.

## Verification

The testbench verifies:
- Counter operation and reset.
- ALU addition and subtraction.
- Multiplexer selection.

