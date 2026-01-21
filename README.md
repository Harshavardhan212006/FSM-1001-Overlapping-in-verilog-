# Design and Implementation of an Overlapping Sequence Detector (1001) Using Verilog HDL

## Author
Y. Harshavardhan Reddy  
B.Tech – Electronics and Communication Engineering  

---

## Abstract
This project presents the design and simulation of an overlapping sequence detector for the binary pattern **1001** using Verilog HDL. The detector is implemented as a **Mealy finite state machine (FSM)**, where the output depends on both the current state and the input. The design supports overlapping pattern detection, allowing consecutive occurrences of the sequence without missing intermediate bits. Functional verification is performed using a dedicated Verilog testbench.

---

## Keywords
Finite State Machine, Mealy FSM, Sequence Detector, Overlapping Detection, Verilog HDL, RTL Design

---

## 1. Introduction
Sequence detectors are widely used in digital systems such as communication receivers, protocol controllers, and pattern recognition circuits. An overlapping sequence detector allows the detection of patterns that share common bits, improving detection efficiency.

This project focuses on designing an overlapping sequence detector for the pattern **1001** using a Mealy FSM approach in Verilog HDL.

---

## 2. Pattern Specification

- Target pattern: **1001**
- Detection type: **Overlapping**
- FSM type: **Mealy Machine**
- Output `z = 1` when pattern is detected
- Output `z = 0` otherwise

---

## 3. FSM Architecture

### 3.1 State Definition

| State | Meaning |
|------|--------|
| s0 | Initial state (no match) |
| s1 | Detected `1` |
| s2 | Detected `10` |
| s3 | Detected `100` |

---

### 3.2 State Transition Description

- From **s0**:
  - Input `1` → s1
  - Input `0` → s0

- From **s1**:
  - Input `1` → s1
  - Input `0` → s2

- From **s2**:
  - Input `1` → s2
  - Input `0` → s3

- From **s3**:
  - Input `1` → Pattern detected (`z = 1`), go to s1 (overlapping)
  - Input `0` → Go to s0

---

## 4. Overlapping Detection Explanation
Overlapping detection ensures that after detecting **1001**, the FSM does not reset completely but instead transitions to a state that preserves useful history. In this design, after detecting the pattern, the FSM transitions from **s3** to **s1**, allowing immediate detection of overlapping patterns.

Example:
Input : 1 0 0 1 0 0 1
Output : 0 0 0 1 0 0 1

---

## 5. RTL Design Description

### 5.1 State Register
The present state register updates on the positive edge of the clock or resets asynchronously.

### 5.2 Next-State Logic
Combinational logic determines the next state based on the current state and input `x`.

### 5.3 Output Logic
The output `z` is asserted in state **s3** when the input `x = 1`, following Mealy machine behavior.

---

## 6. Testbench and Verification

### Testbench Features
- Clock generation
- Reset initialization
- Multiple input sequences
- Observation of output `z`
- Functional verification of overlapping detection

### Verification Outcome
The simulation confirms that the output is asserted exactly when the pattern **1001** is detected, including overlapping cases.

---

## 7. Tools Used
- Verilog HDL  
- Vivado Simulator  

---

## 8. Applications
- Communication protocol detection
- Bit-stream pattern recognition
- Control sequence monitoring
- Digital signal processing systems

---

## 9. Learning Outcomes
This project helped in understanding:
- FSM modeling in Verilog
- Mealy vs Moore machine concepts
- Overlapping sequence detection
- RTL coding style
- Testbench-based verification

---

## 10. Conclusion
The project successfully implements an overlapping sequence detector for the pattern **1001** using a Mealy FSM. The modular and structured RTL design ensures correctness, scalability, and ease of verification. This project provides a strong foundation for advanced FSM-based designs.

---

## 11. Future Enhancements
- Non-overlapping sequence detection
- Support for different patterns using parameters
- Moore FSM implementation
- FPGA synthesis and hardware testing

