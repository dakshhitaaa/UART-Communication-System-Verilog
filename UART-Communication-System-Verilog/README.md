# UART Communication System using Verilog

## Project Overview
This project implements a UART (Universal Asynchronous Receiver-Transmitter) communication system using Verilog HDL.

It consists of a UART transmitter, UART receiver, and a top module connecting both modules for serial loopback communication.

## Features
- UART Transmitter (TX)
- UART Receiver (RX)
- 8-bit data transmission
- LSB-first data transfer
- 9600 baud rate
- 50 MHz system clock
- FSM-based RTL design
- UART loopback verification

## Design Architecture
The transmitter converts parallel data into serial data. The receiver takes the serial data and reconstructs the original 8-bit parallel data.

The transmitter output is directly connected to the receiver input in loopback configuration.

## Baud Rate Calculation

System Clock = 50 MHz

Baud Rate = 9600

Clock Cycles per Bit:

CLKS_PER_BIT = 50,000,000 / 9600 ≈ 5208

## Tools Used
- Verilog HDL
- Xilinx Vivado 2019.2
- Vivado Simulator

## Simulation Result

Test Input: 10110010

Received Output: 10110010

Result: UART Loopback SUCCESS!

## Project Structure
- RTL: Design modules
- Testbench: Simulation testbenches
- Simulation: Waveform screenshots

## Future Improvements
- Parameterised baud rate selection
- Parity-bit support
- Multiple-byte transmission
- More comprehensive verification using SystemVerilog