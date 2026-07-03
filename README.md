# UART Transmitter

## Overview

This project implements a UART (Universal Asynchronous Receiver Transmitter) Transmitter in Verilog HDL for serial communication.

## Internship Details

**Organization:** CodTech IT Solutions  
**Intern ID:** CITS2417

## Features

- UART serial transmission
- 8-bit data transfer
- Start and stop bits
- Clock-driven operation

## Tools Used

- Verilog HDL
- Visual Studio Code
- Icarus Verilog
- GTKWave

## Folder Structure

```
src/
tb/
waveforms/
README.md
```

## Simulation

Compile

```bash
iverilog -o uart.out src/uart_tx.v tb/uart_tx_tb.v
```

Run

```bash
vvp uart.out
```

View Waveform

```bash
gtkwave uart.vcd
```

## Simulation Result

![Waveform](waveform/uart_waveform.png)

## Author

**Rayi Pradeesh**