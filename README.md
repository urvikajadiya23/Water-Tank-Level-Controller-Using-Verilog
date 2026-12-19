# Water Tank Level Controller Using Verilog HDL

## Overview

This project implements an automated water tank level controller using Verilog HDL and a finite state machine (FSM).

The controller monitors water-level sensor inputs and automatically switches the motor ON or OFF according to the water level. It also incorporates dry-run protection and sensor fault handling to prevent unsafe motor operation.

The project was developed as part of the VLSI Design Using Verilog internship programme at NIELIT.

## Objectives

- Design an automated water tank monitoring and motor control system.
- Implement a finite state machine using Verilog HDL.
- Prevent tank overflow through high-level sensor monitoring.
- Incorporate dry-run protection.
- Handle invalid sensor combinations.
- Verify the functionality using a Verilog testbench.

## Tools and Technologies

- Verilog HDL
- Xilinx Vivado
- Finite State Machine (FSM)
- RTL Design
- Functional Simulation
- Testbench-based Verification

## System Architecture

The controller receives water-level sensor signals, a dry-run protection signal, a clock and a reset input.

Based on these inputs and its current state, the controller determines whether the motor should be switched ON or OFF.

```text
 HIGH ────────┐
              │
 LOW ─────────┤
              │    ┌─────────────────────┐
 dry_run ─────┼───►│ Water Tank Level    │
              │    │ Controller (FSM)    ├───► motor
 clk ─────────┤    │                     │
              │    └─────────────────────┘
 reset ───────┘
```

## Input and Output Signals

| Signal | Direction | Description |
|--------|-----------|-------------|
| clk | Input | System clock |
| reset | Input | Active-high asynchronous reset |
| HIGH | Input | Upper water-level sensor |
| LOW | Input | Lower water-level sensor |
| dry_run | Input | Active-high dry-run protection signal |
| motor | Output | Motor control signal |

## Working Principle

The controller consists of two states:

- **MOTOR_ON:** Motor is activated to fill the tank.
- **MOTOR_OFF:** Motor is deactivated.

When the tank is empty, the motor is switched ON. It continues operating until the tank becomes full, a sensor fault is detected or the dry-run signal is asserted.

The motor remains OFF during reset.

### Sensor Logic

| HIGH | LOW | Condition | Controller action |
|------|-----|-----------|-------------------|
| 0 | 0 | Tank empty | Motor ON |
| 0 | 1 | Partially filled | Retain current state |
| 1 | 0 | Invalid sensor combination | Motor OFF |
| 1 | 1 | Tank full | Motor OFF |

### Dry-Run Protection

When `dry_run` is asserted, the controller transitions to the MOTOR_OFF state on the next rising clock edge, regardless of the water-level sensor inputs.

### Reset Behaviour

When `reset` is asserted, the controller immediately transitions to the MOTOR_OFF state.

## FSM Design

The design follows a Moore state machine architecture with two states.

### State 1: MOTOR_OFF

- Motor output is 0.
- Transitions to MOTOR_ON when both water-level sensors indicate an empty tank and dry-run protection is inactive.

### State 2: MOTOR_ON

- Motor output is 1.
- Transitions to MOTOR_OFF when the tank is full, an invalid sensor combination is detected or dry-run protection is asserted.

## Repository Structure

```text
Water-Tank-Level-Controller-Using-Verilog/
├── rtl/
│   └── Water_Controller.v
├── testbench/
│   └── Water_Controller_tb.v
├── results/
│   └── simulation_waveform.png
├── docs/
│   └── state_diagram.png
└── README.md
```

## Functional Verification

The Verilog testbench exercises the controller under different water-level and protection conditions.

### Test Scenarios

| Test case | Condition | Expected motor output |
|-----------|-----------|-----------------------|
| 1 | Reset asserted | OFF |
| 2 | Tank empty | ON |
| 3 | Water reaches lower sensor | ON |
| 4 | Tank full | OFF |
| 5 | Water falls below upper sensor | OFF |
| 6 | Tank empty again | ON |
| 7 | Dry-run condition | OFF |
| 8 | Dry-run released with empty tank | ON |

Motor state transitions occur on the rising clock edge, except for asynchronous reset.

## Simulation Results

The testbench uses a clock period of 10 ns and applies different sensor combinations to verify the controller behaviour.

Simulation waveforms can be found in the `results/` directory.

## Key Design Concepts

- Register Transfer Level (RTL) modelling
- Finite State Machine (FSM) design
- Moore state machine architecture
- Sequential and combinational logic
- Asynchronous reset
- Motor control logic
- Fault handling
- Functional verification

## Future Improvements

- Add self-checking testbench assertions.
- Include sensor debouncing and synchronisation.
- Implement configurable water-level thresholds.
- Add fault indication and alarm outputs.
- Implement and validate the controller on an FPGA board.

## Acknowledgements

Developed as part of the VLSI Design Using Verilog internship programme at NIELIT (National Institute of Electronics and Information Technology).

## Author

Urvika Jadiya

ECE Undergraduate | VLSI and Digital Design Enthusiast
