# 4-Bit ALU Design and Verification Using Verilog

## Overview

This project focuses on learning and implementing digital hardware using Verilog HDL.

As part of my Phase 1 Verilog learning journey, I designed a 4-bit Arithmetic Logic Unit (ALU) capable of performing eight arithmetic and logical operations.

The project also explores RTL design, combinational logic, simulation, waveform analysis, and testbench development. Finally, I developed an exhaustive testbench to verify all 2,048 possible input combinations.

## Project Objectives

- Understand the fundamentals of Verilog HDL.
- Implement combinational digital circuits using RTL.
- Understand how arithmetic and logical operations are implemented in hardware.
- Develop and simulate a 4-bit ALU.
- Learn testbench development and functional verification.
- Perform exhaustive testing to check the correctness of the design.

## Topics Covered

### 1. Verilog Fundamentals
- Modules and port declarations
- Input and output signals
- Vectors and bit widths
- Verilog data types (`wire`, `reg`, `logic`)
- Verilog operators
- Continuous assignments (`assign`)

### 2. Combinational Logic
- Basic logic gates
- Boolean operations
- Multiplexers (MUX)
- Demultiplexers (DEMUX)
- Encoders and decoders
- `always @(*)` blocks
- Conditional statements (`if-else`)
- `case` statements
- Blocking and nonblocking assignments

### 3. Arithmetic Circuits
- Half Adder
- Full Adder
- 4-bit Ripple Carry Adder

### 4. Simulation and Verification
- Testbench fundamentals
- Design Under Test (DUT)
- Test stimulus generation
- `$display` and `$monitor`
- Waveform generation using `$dumpfile` and `$dumpvars`
- Waveform analysis
- Self-checking testbenches
- Tasks and reusable verification code
- Exhaustive testing using nested `for` loops
- PASS/FAIL checking

## Project: 4-Bit Arithmetic Logic Unit (ALU)

### ALU Specifications

The ALU has three inputs and two outputs:

| Signal | Width | Description |
|---|---:|---|
| A | 4 bits | First operand |
| B | 4 bits | Second operand |
| sel | 3 bits | Operation selector |
| out | 4 bits | Operation result |
| carry | 1 bit | Carry output for addition |

### Supported Operations

| sel | Operation | Description |
|---|---|---|
| 000 | Addition | A + B |
| 001 | Subtraction | A - B |
| 010 | AND | A & B |
| 011 | OR | A \| B |
| 100 | XOR | A ^ B |
| 101 | NOT | ~A |
| 110 | Left Shift | A << 1 |
| 111 | Right Shift | A >> 1 |

**Note:** The carry output is meaningful only for addition. It is set to zero for all other operations.

### Design Evolution

Two versions of the ALU design are included:

- **Initial Version:** My first implementation of the ALU.
- **Final Version:** The corrected and refined implementation using combinational RTL and a `case` statement, with proper carry handling and default output assignments to avoid unintended latches.

## Verification

The ALU was verified through three stages of testbench development.

### Verification Approach

### Stage 1: Basic Simulation

A basic testbench was developed to:
1. Apply manually selected input combinations.
2. Test all eight ALU operations.
3. Observe output changes using $monitor.
4. Generate waveform data using $dumpfile and $dumpvars.

File: testbench/tb_alu_basic.sv


### Stage 2:  Exhaustive Verification

1. Applied input combinations to the ALU.
2. Calculated expected results independently using a reference model.
3. Compared actual outputs with expected outputs.
4. Recorded PASS or FAIL results.
5. Used nested `for` loops to test every possible combination.
   
Since the ALU has:
- 8 possible operations
- 16 possible values of A
- 16 possible values of B

The total number of possible input combinations is:

\[
8 \times 16 \times 16 = 2048
\]

### Simulation Results

| Parameter | Result |
|---|---:|
| Total test cases | 2,048 |
| Passed | 2,048 |
| Failed | 0 |
| Success rate | 100% |

All 2,048 input combinations passed the verification test.

File: testbench/tb_alu_exhaustive.sv

## Tools Used

- **Language:** Verilog HDL / SystemVerilog (testbench)
- **Simulation:** Icarus Verilog
- **Simulation Environment:** EDA Playground
- **Waveform Analysis:** EPWave

## Repository Structure

```text
4-bit-ALU-Verilog/
│
├── README.md
│
├── rtl/
│   ├── alu.sv
│   
│
├── testbench/
│   └── tb_alu_basic.sv
|   └── tb_alu_exhaustive.sv    
│
└── simulation/
    └── simulation_result.png
```

## Learning Outcomes

Through this project, I gained practical experience in:

- Translating digital logic concepts into Verilog RTL.
- Designing combinational hardware.
- Understanding arithmetic and logical operations at the hardware level.
- Writing testbenches to stimulate and verify a design.
- Using simulation waveforms to observe hardware behavior.
- Implementing self-checking and exhaustive verification.

This project represents the completion of Phase 1 of my Verilog and RTL design learning roadmap.

## Future Learning

The next stage of my learning journey focuses on sequential RTL design, including flip-flops, registers, counters, shift registers, and finite state machines.

---

*This is a learning project developed as part of my preparation for a career in digital design and RTL engineering.*
