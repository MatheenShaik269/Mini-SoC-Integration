# Mini-SoC Integration Using Verilog HDL

## Project Overview

This project implements a simple Mini System-on-Chip (Mini-SoC) using Verilog HDL. It integrates a 4-bit counter, an Arithmetic Logic Unit (ALU), and a 2:1 multiplexer into a single top-level design.

The project demonstrates RTL design, module integration, combinational and sequential logic, and functional simulation.

## Architecture

The Mini-SoC consists of three main functional blocks:

1. **Counter:** A 4-bit counter with an active-high asynchronous reset.
2. **ALU:** Performs addition and subtraction on two 2-bit operands.
3. **2:1 Multiplexer:** Selects either the upper two counter bits or the ALU output.

### Block Diagram

```text
                 +------------------+
       clk ----->|                  |
       rst ----->|   4-bit Counter  |
                 |                  |
                 +--------+---------+
                          |
                   4-bit Count
                     /       \
                    /         \
             [3:2]             [1:0]
                |                 |
                |        +--------v---------+
                |        |                  |
                +------->|       ALU        |
                |        |                  |
                |        +--------+---------+
                |                 |
                |              ALU Output
                |                 |
                v                 v
                 +----------------+
                 |   2:1 MUX      |
       mux_sel ->|                |
                 +-------+--------+
                         |
                      mux_out
```

## Project Modules

| File | Description |
|---|---|
| `counter.v` | 4-bit counter with asynchronous reset |
| `alu.v` | 2-bit addition and subtraction unit |
| `mux2x1.v` | 2:1 multiplexer |
| `mini_soc.v` | Top-level module integrating all blocks |
| `mini_soc_tb.v` | Testbench for functional verification |
| `run.sh` | Script for compilation and simulation |

## Functional Description

### 1. Counter

- 4-bit free-running binary counter.
- Increments on every positive clock edge.
- Active-high asynchronous reset.
- Counter output is connected to the ALU and multiplexer.

### 2. Arithmetic Logic Unit (ALU)

The ALU uses two 2-bit operands derived from the counter output.

| `alu_sel` | Operation |
|---|---|
| 0 | Subtraction (A - B) |
| 1 | Addition (A + B) |

The ALU produces a 3-bit output.

### 3. Multiplexer

The multiplexer selects between the counter's upper two bits and the ALU output.

| `mux_sel` | Selected Output |
|---|---|
| 0 | Counter[3:2] |
| 1 | ALU Output |

## Simulation Waveform

The following waveform demonstrates the functional behavior of the integrated Mini-SoC, including counter operation, ALU selection, and multiplexer output.

![Mini-SoC Simulation Waveform](images/mini_soc_waveform.png)

## Tools Used

- **HDL:** Verilog
- **Simulator:** Verilator 5.038
- **Waveform Viewer:** GTKWave 3.3.104
- **Operating System:** Ubuntu 22.04 LTS

## Simulation Instructions

Clone the repository:

```bash
git clone https://github.com/MatheenShaik269/Mini-SoC-Integration.git
```

Navigate to the project directory:

```bash
cd Mini-SoC-Integration
```

Give execution permission to the simulation script:

```bash
chmod +x run.sh
```

Run the simulation:

```bash
./run.sh
```

The script compiles the Verilog modules using Verilator, executes the testbench, generates a VCD waveform file, and opens GTKWave for waveform analysis.

## Verification

The testbench verifies:

- Asynchronous reset functionality.
- Counter increment operation.
- ALU addition operation.
- ALU subtraction operation.
- Multiplexer selection functionality.
- Integration of all modules.

## Project Structure

```text
Mini-SoC-Integration/
│
├── images/
│   └── mini_soc_waveform.png
│
├── alu.v
├── counter.v
├── mux2x1.v
├── mini_soc.v
├── mini_soc_tb.v
├── run.sh
├── README.md
└── .gitignore
```

## Future Improvements

- Integrate additional peripherals.
- Add memory interface and register bank.
- Introduce bus-based communication.
- Extend the ALU with additional arithmetic and logical operations.
- Explore synthesis and timing analysis.

## Author

**Shaik Abdul Matheen**

B.Tech – Electronics and Communication Engineering

GitHub: [MatheenShaik269](https://github.com/MatheenShaik269)

---

*This project is developed as part of learning RTL design, digital system integration, and functional verification using Verilog HDL.*
