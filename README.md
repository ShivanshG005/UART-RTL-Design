# UART RTL Design

## Overview

This project implements a UART (Universal Asynchronous Receiver/Transmitter) in SystemVerilog. It demonstrates the complete data transmission and reception flow using a modular RTL design along with a simple SystemVerilog testbench for functional verification.

---

## Features

- Baud Rate Generator
- UART Transmitter (TX)
- UART Receiver (RX)
- 8-bit Serial Data Transmission
- Parity Bit Generation and Checking
- Framing Error Detection
- TX Done and RX Done Status Signals
- Modular SystemVerilog RTL Design
- Basic SystemVerilog Testbench
- Functional Simulation in Xilinx Vivado

---

## Project Structure

```
UART-RTL-Design/
│
├── baud_gen.sv
├── uart_tx.sv
├── uart_rx.sv
├── uart_tb.sv
├── uart_simulation.png
└── README.md
```

---

## Module Description

### baud_gen.sv
Generates the baud clock tick used to synchronize UART transmission and reception.

### uart_tx.sv
Implements the UART transmitter.
- Serializes 8-bit parallel data
- Generates start, parity, and stop bits
- Indicates completion using `tx_done`

### uart_rx.sv
Implements the UART receiver.
- Detects the start bit
- Receives serial data
- Checks the parity bit
- Detects framing errors
- Indicates successful reception using `rx_done`

### uart_tb.sv
Basic SystemVerilog testbench used to:
- Generate clock and reset
- Apply test data to the transmitter
- Connect transmitter output to receiver input
- Verify correct UART operation through simulation

---

## Simulation

The design was simulated using **Xilinx Vivado**.

The simulation verifies:
- Baud tick generation
- UART transmission
- UART reception
- Correct data transfer
- Parity checking
- Framing error detection
- TX Done and RX Done signals

Simulation waveform:

![UART Simulation](uart_simulation.png)

---

## Tools Used

- SystemVerilog
- Xilinx Vivado

---

## Future Enhancements

- Configurable baud rate
- Multiple parity modes
- FIFO buffers
- 16× oversampling receiver
- Interrupt support
- Advanced SystemVerilog verification environment

---

## Author

**Shivansh Gautam**
