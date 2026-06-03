# FSM-Based Vending Machine Controller

A Verilog implementation of a Finite State Machine (FSM) based vending machine controller developed as part of the EE210 Digital Circuits course at IIT Guwahati.

## Overview

This project models a single-product vending machine that accepts dimes (10¢) and quarters (25¢). The machine tracks the deposited balance, dispenses a product priced at 50¢, and returns change when applicable.

## Features

- FSM-based control logic
- Coin acceptance using dimes and quarters
- Balance tracking
- Product dispensing
- Change dispensing for excess amount
- Synchronous design using clock and reset

## FSM States

### IDLE
- Initial state
- Waits for coin insertion
- Balance is zero

### DEPOSITING
- Accepts coins
- Updates current balance
- Waits for product selection

### DISPENSE
- Dispenses product
- Returns change if required
- Resets balance and returns to IDLE

## Inputs

| Signal | Description |
|----------|-------------|
| CLOCK | System clock |
| RESET | Active-high reset |
| DIME_IN | Indicates insertion of a 10¢ coin |
| QUARTER_IN | Indicates insertion of a 25¢ coin |
| SELECT | User selects the product |

## Outputs

| Signal | Description |
|----------|-------------|
| PROD_DISPENSE | Product dispense signal |
| CHANGE_DISPENSE | Change dispense signal |
| CURR_BAL | Current deposited balance |

## Project Structure

```text
FSM-BASED-VENDING-MACHINE-CONTROLLER/
├── design.sv
├── testbench.sv
├── Assignment_Problem_Statement.pdf
└── README.md