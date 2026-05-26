# UART Verification Environment

## Overview

SystemVerilog-based UART verification environment developed using open-source tools.

The project validates UART protocol functionality using:
- randomized transactions
- driver-monitor-scoreboard architecture
- assertions
- waveform-based debugging
- error injection testing

---

## Features

- UART transmitter RTL
- Baud-rate timing support
- Randomized verification traffic
- Driver and monitor architecture
- Scoreboard-based checking
- Assertion-based validation
- Framing error injection
- GTKWave waveform debugging

---

## Tools Used

- Verilator
- GTKWave
- SystemVerilog
- VS Code
- Ubuntu WSL

---

## Project Structure

rtl/
tb/
docs/
tests/

---

## Run Instructions

### Compile

make compile

### Run

make run

### Open Waveform

make wave

---

## Verification Features

- Protocol validation
- Timing verification
- Edge-case testing
- Framing error injection
- Self-checking verification
- Assertion-based checks
