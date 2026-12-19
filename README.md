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

###
