# 1-to-4 Demultiplexer Using Verilog

## Overview

This project implements a **1-to-4 Demultiplexer (DEMUX)** using Verilog HDL.

A demultiplexer is a combinational digital circuit that takes one input and routes it to one of several outputs based on select lines.

This project contains:

* Verilog RTL design
* Verilog testbench
* Truth table
* Simulation output
* VCD waveform generation
* Icarus Verilog simulation instructions

---

## Block Diagram

```text
                       +----------------+
                       |                |
data_in -------------->|                |----> Y0
                       |   1-to-4       |
sel[1:0] ------------->| DEMUX          |----> Y1
                       |                |
                       |                |----> Y2
                       |                |
                       |                |----> Y3
                       +----------------+
```

---

## Working Principle

The select input determines which output receives the input signal.

```text
sel = 00  →  Y0 = data_in

sel = 01  →  Y1 = data_in

sel = 10  →  Y2 = data_in

sel = 11  →  Y3 = data_in
```

All non-selected outputs remain LOW.

---

## Truth Table

| Data Input | Select | Y0 | Y1 | Y2 | Y3 |
| ---------- | ------ | -- | -- | -- | -- |
| 0          | 00     | 0  | 0  | 0  | 0  |
| 0          | 01     | 0  | 0  | 0  | 0  |
| 0          | 10     | 0  | 0  | 0  | 0  |
| 0          | 11     | 0  | 0  | 0  | 0  |
| 1          | 00     | 1  | 0  | 0  | 0  |
| 1          | 01     | 0  | 1  | 0  | 0  |
| 1          | 10     | 0  | 0  | 1  | 0  |
| 1          | 11     | 0  | 0  | 0  | 1  |

---

## Boolean Expressions

The four outputs can be represented as:

```text
Y0 = Data × ~S1 × ~S0

Y1 = Data × ~S1 × S0

Y2 = Data × S1 × ~S0

Y3 = Data × S1 × S0
```

---

## Project Structure

```text
demultiplexer-verilog/
│
├── README.md
├── demux_1to4.v
├── tb_demux_1to4.v
│
└── output/
    └── simulation_output.txt
```

---

## Requirements

The project can be simulated using:

* Icarus Verilog
* ModelSim
* QuestaSim
* Vivado Simulator

GTKWave can be used to view the generated waveform.

---

## Running With Icarus Verilog

Compile the RTL and testbench:

```bash
iverilog -o demux_sim demux_1to4.v tb_demux_1to4.v
```

Run the simulation:

```bash
vvp demux_sim
```

Expected output:

```text
==========================================
       1-to-4 DEMULTIPLEXER TEST
==========================================
Time    Data    Sel     Y0 Y1 Y2 Y3
------------------------------------------
10      0       00      0  0  0  0
20      1       00      1  0  0  0
30      1       01      0  1  0  0
40      1       10      0  0  1  0
50      1       11      0  0  0  1
60      0       10      0  0  0  0
------------------------------------------
Simulation completed successfully.
==========================================
```

---

## Viewing the Waveform

The testbench generates:

```text
demux_1to4.vcd
```

Open it using:

```bash
gtkwave demux_1to4.vcd
```

Add these signals:

```text
data_in
sel
y0
y1
y2
y3
```

The waveform demonstrates that the input is routed to exactly one output according to the select signal.

---

## Verification

The testbench verifies all four select combinations:

```text
00 → Y0
01 → Y1
10 → Y2
11 → Y3
```

It also verifies that when the input is LOW, all outputs remain LOW.

---

## Applications

Demultiplexers are commonly used in:

* Digital communication
* Data routing
* Memory systems
* Microprocessor systems
* Address decoding
* Data transmission
* Digital switching
* FPGA designs

---

## Learning Objectives

This project demonstrates:

* Verilog combinational logic
* `always @(*)`
* `case` statements
* Select-line based data routing
* Testbench development
* Simulation
* Waveform analysis

---

## Future Improvements

The project can be extended to:

* 1-to-8 DEMUX
* 1-to-16 DEMUX
* Parameterized DEMUX
* Hierarchical DEMUX
* DEMUX using continuous assignments
* DEMUX using gates
* FPGA implementation

---

## License

This project is intended for educational and academic purposes.

---

## Author

**Your Name**

1-to-4 Demultiplexer Using Verilog HDL
