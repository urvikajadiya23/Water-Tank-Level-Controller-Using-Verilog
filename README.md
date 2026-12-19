# Water Tank Level Controller Using Verilog HDL

## 📌 Project Overview

An FSM-based automated water tank level controller designed using Verilog HDL. The controller monitors water-level sensor inputs and controls the motor operation accordingly.

The design incorporates dry-run protection, invalid sensor combination handling and asynchronous reset.

This project was developed as part of the **VLSI Design Using Verilog internship programme at NIELIT**.

## 🎯 Project Objectives

- Design an automated water tank level controller.
- Implement a two-state Moore Finite State Machine (FSM).
- Control motor operation based on water-level sensor inputs.
- Incorporate dry-run protection.
- Handle invalid sensor combinations.
- Perform functional verification using a Verilog testbench.

## 🛠️ Tools and Technologies

- Verilog HDL
- Xilinx Vivado
- Register Transfer Level (RTL) Design
- Finite State Machine (FSM)
- Behavioral Simulation
- Functional Verification

## 📂 Repository Structure

    Water-Tank-Level-Controller-Using-Verilog/
    │
    ├── rtl/
    │   └── Water_Controller.v
    │
    ├── testbench/
    │   └── Water_Controller_tb.v
    │
    ├── results/
    │   └── simulation_waveform.png
    │
    └── README.md

## ⚙️ Input and Output Signals

| Signal | Direction | Description |
|--------|-----------|-------------|
| clk | Input | System clock |
| reset | Input | Active-high asynchronous reset |
| HIGH | Input | Upper water-level sensor |
| LOW | Input | Lower water-level sensor |
| dry_run | Input | Dry-run protection signal |
| motor | Output | Motor control signal |

## 🔄 Working Principle

The controller operates using two states:

### MOTOR_ON
- Motor output is HIGH.
- The motor continues filling the tank until it becomes full.
- The motor switches OFF if a sensor fault or dry-run condition occurs.

### MOTOR_OFF
- Motor output is LOW.
- The motor remains OFF until the tank becomes empty.
- The motor switches ON when the tank is empty and dry-run protection is inactive.

## 📊 Sensor Logic

| HIGH | LOW | Tank Condition | Motor Behaviour |
|------|-----|----------------|-----------------|
| 0 | 0 | Empty | ON |
| 0 | 1 | Partially filled | Retain current state |
| 1 | 0 | Invalid sensor condition | OFF |
| 1 | 1 | Full | OFF |

*The above conditions assume reset and dry_run are inactive.*

## 🧠 FSM Design

The controller follows a Moore FSM architecture, where the motor output depends on the current state.

| State | Motor Output |
|-------|--------------|
| MOTOR_OFF | 0 |
| MOTOR_ON | 1 |

### State Transition Logic

| Current State | HIGH | LOW | Next State |
|---------------|------|-----|------------|
| OFF | 0 | 0 | ON |
| OFF | 0 | 1 | OFF |
| OFF | 1 | 0 | OFF |
| OFF | 1 | 1 | OFF |
| ON | 0 | 0 | ON |
| ON | 0 | 1 | ON |
| ON | 1 | 0 | OFF |
| ON | 1 | 1 | OFF |

## 🛡️ Protection Mechanisms

### Dry-Run Protection
When `dry_run` is asserted, the controller transitions to the MOTOR_OFF state on the next rising clock edge.

### Sensor Fault Handling
The sensor combination HIGH = 1 and LOW = 0 is considered invalid. The controller switches the motor OFF on the next rising clock edge.

### Asynchronous Reset
When reset is asserted, the controller immediately enters the MOTOR_OFF state.

## 🧪 Testbench and Functional Verification

A Verilog testbench is designed to evaluate the functionality of the controller under different operating conditions.

### Simulation Parameters

| Parameter | Value |
|-----------|-------|
| Timescale | 1ns / 1ps |
| Clock Period | 10 ns |
| Clock Frequency | 100 MHz |
| Simulation Type | Behavioral Simulation |

### Test Scenarios

| Test Case | Condition | Expected Motor Output |
|-----------|-----------|-----------------------|
| TC01 | Reset asserted | OFF |
| TC02 | Tank empty | ON |
| TC03 | Water reaches lower sensor | ON |
| TC04 | Tank full | OFF |
| TC05 | Water falls below upper sensor | OFF |
| TC06 | Tank empty again | ON |
| TC07 | Dry-run condition | OFF |
| TC08 | Dry-run released with empty tank | ON |

## 💻 RTL Implementation

The RTL design consists of three primary sections:

- **Sequential Logic:** Updates the current state on the rising clock edge and handles asynchronous reset.
- **Combinational Logic:** Determines the next state based on sensor inputs and the current state.
- **Output Logic:** Generates the motor control signal based on the current state.

## 📈 Simulation Results

The testbench applies different water-level sensor combinations, reset conditions and dry-run signals to evaluate the motor switching behaviour.
![Behavioral Simulation](Results/simulation_waveform.png)

## 📚 Learning Outcomes

- RTL design using Verilog HDL.
- Moore FSM implementation.
- Sequential and combinational logic design.
- Testbench development.
- Functional verification.
- Asynchronous reset implementation.
- Fault-handling and protection logic.

## 🚀 Future Work

- Develop a self-checking testbench.
- Extend verification to invalid sensor combinations.
- Test reset conditions during motor operation.
- Incorporate sensor synchronization and debouncing.
- Perform synthesis and timing analysis.
- Explore FPGA-based hardware implementation.

## 📌 Project Status

- [x] RTL Design
- [x] FSM Implementation
- [x] Testbench Development

## 🙏 Acknowledgements

This project was developed as part of the **VLSI Design Using Verilog internship programme at NIELIT**.

## 👩‍💻 Author

**Urvika Jadiya**

B.Tech – Electronics and Communication Engineering

The LNM Institute of Information Technology, Jaipur

**Areas of Interest:** VLSI Design, RTL Development, FPGA and Digital Electronics.
