# ECE 2140 — 1-Bit Comparator & 8-Bit Shift Register (Basys 3 FPGA)

Digital logic final project for GWU ECE 2140 (Spring 2026) combining a discrete-IC 1-bit magnitude comparator on a breadboard with an 8-bit shift register implemented in Verilog HDL on a Xilinx Basys 3 FPGA (Vivado).

## Hardware & Design Summary
- **1-Bit Magnitude Comparator (Breadboard):** Discrete NOT, AND, and OR gates implementing `A > B`, `B > A`, and `A = B` (XNOR) with LED indicators.
- **8-Bit Shift Register (Basys 3 FPGA):** Synchronous 8-bit register clocked at 100 MHz (`W5`) with switch `data_in` (`V17`), manual trigger `shift_btn` (`U18`), synchronous `reset` (`W19`), and outputs mapped to `Q[7:0]` LEDs (`U16`–`V14`).
- **Key Observation:** Manual button triggering exhibited contact bouncing, highlighting the need for hardware/FSM debouncing on mechanical inputs.

## Files
- [`src/PROJECT2B.v`](src/PROJECT2B.v) — 8-bit shift register RTL
- [`constraints/Master.xdc`](constraints/Master.xdc) — Basys 3 pin assignments
- [`docs/archive/ECE_2140_Final_Project.pdf`](docs/archive/ECE_2140_Final_Project.pdf) — Original submitted lab report (unchanged)

## Audit Notes
- The handwritten shift-register truth table sketches bidirectional control (`1 = right`, `0 = left`), whereas the synthesized `PROJECT2B.v` implements a unidirectional left shift (`Q <= {Q[6:0], data_in}`) triggered on the rising edge of `shift_btn`.
