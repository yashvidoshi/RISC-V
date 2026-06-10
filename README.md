#  Single-Cycle RISC-V Processor

A custom **Single-Cycle RISC-V Processor** designed and implemented in **Verilog HDL**. This project demonstrates the complete execution of fundamental RISC-V instructions using a classic single-cycle datapath architecture, where every instruction is fetched, decoded, executed, and completed within a single clock cycle.

The processor was developed to gain hands-on experience with **Computer Architecture**, **Digital Design**, **RTL Design**, **Processor Verification**, and the **RISC-V Instruction Set Architecture (ISA)**.

---

![Verilog](https://img.shields.io/badge/Language-Verilog-blue)
![RISC-V](https://img.shields.io/badge/ISA-RISC--V-green)
![Architecture](https://img.shields.io/badge/Architecture-Single--Cycle-orange)
![Simulation](https://img.shields.io/badge/Simulation-GTKWave-success)

---

#  Project Overview

This processor implements a subset of the RISC-V ISA and consists of the following major building blocks:

* Program Counter (PC)
* Instruction Memory
* Register File
* Sign Extension Unit
* Arithmetic Logic Unit (ALU)
* Control Unit
* ALU Decoder
* Data Memory
* Multiplexers
* PC Increment Logic

The design follows the single-cycle execution model, making it ideal for understanding how a processor works internally before moving to pipelined architectures.

---

#  Processor Datapath

### Processor Architecture

<img width="881" height="453" alt="Screenshot 2026-06-10 at 2 07 05 PM" src="https://github.com/user-attachments/assets/14efb54f-6595-43a0-b9c7-392eb7b7b01f" />


---

#  Features

* Single-Cycle Processor Architecture
* Modular Verilog Implementation
* Instruction Fetch
* Instruction Decode
* Register File Read and Write
* Immediate Generation using Sign Extension
* Arithmetic and Logical Operations
* Memory Read Operations
* Memory Write Operations
* GTKWave Verification
* Icarus Verilog Simulation Support

---

# 🧠 Supported Instruction Formats

The processor currently supports the following RISC-V instruction formats:

| Format | Description                     | Status |
| ------ | ------------------------------- | ------ |
| R-Type | Register-to-Register Operations | ✅      |
| I-Type | Load Instructions               | ✅      |
| S-Type | Store Instructions              | ✅      |

---

# 📖 Supported Instructions

## R-Type Instructions

R-Type instructions perform arithmetic and logical operations using data from two registers.

### Implemented Instructions

| Instruction | Description   |
| ----------- | ------------- |
| add         | Addition      |
| sub         | Subtraction   |
| and         | Bitwise AND   |
| or          | Bitwise OR    |
| slt         | Set Less Than |

### Example

```assembly
or x4, x5, x6
```

Operation:

```text
Destination Register = Source Register 1 OR Source Register 2
```

### R-Type Format

```text
31      25 24   20 19   15 14 12 11    7 6      0
+---------+-------+-------+------+-------+--------+
| funct7  |  rs2  |  rs1  |funct3|  rd   | opcode |
+---------+-------+-------+------+-------+--------+
```

---

## I-Type Instructions

I-Type instructions use an immediate value together with a register operand.

### Implemented Instructions

| Instruction | Description |
| ----------- | ----------- |
| lw          | Load Word   |

### Example

```assembly
lw x6, -4(x9)
```

Operation:

```text
Load a 32-bit word from memory into a register
```

### I-Type Format

```text
31                     20 19   15 14 12 11    7 6      0
+-----------------------+-------+------+-------+--------+
|      immediate        |  rs1  |funct3|  rd   | opcode |
+-----------------------+-------+------+-------+--------+
```

---

## S-Type Instructions

S-Type instructions store register data into memory.

### Implemented Instructions

| Instruction | Description |
| ----------- | ----------- |
| sw          | Store Word  |

### Example

```assembly
sw x6, 8(x9)
```

Operation:

```text
Store a 32-bit word from a register into memory
```

### S-Type Format

```text
31      25 24   20 19   15 14 12 11    7 6      0
+---------+-------+-------+------+-------+--------+
| imm[11:5]| rs2  | rs1   |funct3|imm[4:0]|opcode|
+---------+-------+-------+------+-------+--------+
```

---

# 🔍 Instruction Verification

The processor was verified using GTKWave waveforms and simulation results.

---

## I-Type Verification

### Instruction

```assembly
lw x6, -4(x9)
```

### Machine Code

```text
FFC4A303
```

### Verification Results

* Immediate value sign-extended correctly
* Effective memory address calculated correctly
* Data memory read successfully
* Register write-back completed successfully

### Waveform

<img width="1470" height="956" alt="Itypess" src="https://github.com/user-attachments/assets/5cdc5f86-6231-418d-8152-0d3789539e7f" />

---

## S-Type Verification

### Instruction

```assembly
sw x6, 8(x9)
```

### Machine Code

```text
0064A423
```

### Verification Results

* Immediate generated correctly
* Address calculation verified
* Memory write operation verified

### Waveform
<img width="1470" height="956" alt="stype" src="https://github.com/user-attachments/assets/815d3acb-e3a9-42be-a06e-2380ee64a4ab" />


---

## R-Type Verification

### Instruction

```assembly
or x4, x5, x6
```

### Machine Code

```text
0062E233
```

### Verification Results

* Register operands fetched correctly
* ALU operation verified
* Result written back successfully

### Waveform

<img width="1470" height="956" alt="Rtype" src="https://github.com/user-attachments/assets/44a5b1d8-b20e-4a1b-87f4-30673630b65b" />

---

# 🧪 Test Program

The processor was tested using a sequence of instructions covering all supported instruction formats.

```assembly
lw x6, -4(x9)
sw x6, 8(x9)
or x4, x5, x6
```

Execution Flow:

1. Load data from memory into a register
2. Store register data into memory
3. Perform a logical operation between two registers
4. Write the result back into the destination register

---

# 📂 Project Structure

```text
risc3/
│
├── single_cycle_top.v
├── single_cycle_top_tb.v
│
├── pc.v
├── pcadder.v
│
├── instruction_memory.v
├── data_memory.v
│
├── register_file.v
├── sign_extend.v
│
├── alu.v
├── alu_decoder.v
│
├── main_decoder.v
├── control_unit_top.v
│
├── mux.v
│
├── memfile.hex
├── single_cycle.vcd
│
├── images/
│   ├── datapath.png
│   ├── Itype_waveform.png
│   ├── Stype_waveform.png
│   └── Rtype_waveform.png
│
└── README.md
```

---

# ⚙️ Simulation

### Compile

```bash
iverilog -o sim single_cycle_top.v single_cycle_top_tb.v
```

### Run

```bash
vvp sim
```

### Open Waveform

```bash
gtkwave single_cycle.vcd
```

---

# 🎯 Learning Outcomes

This project provided practical experience with:

* RISC-V Instruction Set Architecture
* Processor Datapath Design
* Control Unit Design
* ALU Design
* Register File Design
* Memory Interface Design
* Verilog RTL Development
* Functional Verification
* Digital System Debugging
* GTKWave Analysis

---


# 🛠️ Tools Used

| Tool               | Purpose           |
| ------------------ | ----------------- |
| Verilog HDL        | RTL Design        |
| Icarus Verilog     | Simulation        |
| GTKWave            | Waveform Analysis |
| Visual Studio Code | Development       |
| Git & GitHub       | Version Control   |

---

#  Author

**Yashvi Doshi**


##  Acknowledgement

This project was inspired by the processor design methodology presented in *Digital Design and Computer Architecture: RISC-V Edition* by Sarah Harris and David Harris.

---
