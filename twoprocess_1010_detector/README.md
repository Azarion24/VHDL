# 1010 Pattern Detector Module in VHDL

This VHDL code implements a sequential circuit that detects the "1010" pattern in an input bit stream. The design uses a two-process finite state machine (FSM) architecture to track input sequences.

## Module Overview

The pattern detector has the following features:
- Sequential detection of the "1010" bit pattern
- Reset capability to return to initial state
- Output signal that activates when the pattern is detected
- Five-state FSM implementation using two processes

## Entity Declaration

The entity `twoprocess_1010_detector` has:
- A single-bit input `I` for the bit stream
- A reset input `RESET` to initialize the FSM
- A clock input `CLK` for synchronous operation
- A single-bit output `O` that signals pattern detection

## Architecture Implementation

The architecture uses a two-process FSM model:
- The first process handles state registration and reset
- The second process implements state transitions and output logic

### State Definition

The FSM uses five distinct states:
- `S0`: Initial/reset state
- `S1`: State after detecting '1'
- `S2`: State after detecting '10'
- `S3`: State after detecting '101'
- `S4`: State after detecting '1010' (pattern detected)

### Process Structure

1. **State Register Process**:
   - Handles synchronous state updates on clock rising edge
   - Implements asynchronous reset returning to S0

2. **Next State & Output Process**:
   - Determines next state based on current state and input
   - Controls output signal (only active in S4 when pattern is detected)

## Behavior Description

- The FSM starts in state S0
- It progresses through states as it receives the '1010' pattern
- If an incorrect bit is received at any point, it transitions appropriately to maintain pattern tracking
- The output is set to '1' only when the complete pattern '1010' has been detected (state S4)
- After detection, the FSM continues monitoring for new pattern occurrences

## Notes

This implementation represents a classic Mealy-type state machine where the output depends on both the current state and input. The two-process approach provides clean separation between state registration and transition logic, making the design more readable and maintainable.
