# 16-bit Hybrid Reversible Carry Select Adder (CSLA) using Quantum Gates

A square-root reversible carry select adder built from reversible (quantum) gates, modeled in Verilog, validated on FPGA and analyzed at transistor level with Cadence tools.

## Idea

Existing square-root reversible CSLAs use a ripple carry adder (RCA) block for both carry-in cases (Cin = 0 and Cin = 1). This design keeps a compact 2-bit RCA for Cin = 0 and replaces the Cin = 1 block with a **Reversible Binary Excess-1 Converter (RBEC)** built from Peres and Feynman gates. The aim is to cut quantum cost, ancillary inputs and garbage outputs while keeping the delay low.

- **Architecture:** square-root structure made of sequential 2-bit, 3-bit, 4-bit and 5-bit CSLA blocks
- **Gates:** Peres and Feynman (CNOT) gates
- **Metrics considered:** quantum cost, garbage outputs, ancillary inputs, delay
- **Implementation:** Verilog HDL, FPGA validation, Cadence transistor-level analysis

## Results (from the paper)

| Metric | Existing (dual RCA) | Proposed (RCA + RBEC) | Improvement |
|---|---|---|---|
| Quantum cost | 252 | 212 | 15.87% |
| Garbage outputs | 78 | 60 | 23.08% |
| Ancilla inputs | 48 | 44 | 8.33% |

The design was verified on FPGA hardware with Vivado, using Virtual I/O (VIO) and Integrated Logic Analyzer (ILA) cores. Timing was met with no failing endpoints.

![ILA hardware waveform: 10 + 20 = 30](ila_waveform.jpg)

![Vivado post-implementation summary, including debug cores](vivado_summary.jpg)

## Source code

| File | Description |
|---|---|
| [CSLA_RBEC.v](CSLA_RBEC.v) | **Proposed design:** each carry select block uses one ripple carry adder (Cin = 0) and a Reversible Binary Excess-1 Converter (Cin = 1) built from Peres and Feynman gates |
| [CSLA.v](CSLA.v) | Baseline for comparison: two ripple carry adders in each carry select block |
| [tb_CSLA.v](tb_CSLA.v) | Self-checking testbench (corner cases and 10,000 random vectors) |

Structure: 2 (RCA) + 2 + 3 + 4 + 5 = 16 bits, with registered outputs. Gates are modelled behaviorally.

To simulate in Vivado, add `CSLA_RBEC.v` (or `CSLA.v`, not both) and `tb_CSLA.v`, set `tb_CSLA` as the simulation top and run all.

## Paper

[16-bit-CSLA-using-quantum-gates.docx](16-bit-CSLA-using-quantum-gates.docx) - full write-up with background on reversible gates, related work and the proposed architecture.

## Author

B. Dileep Reddy, B.Tech ECE (VLSI), QIS College of Engineering and Technology

- Portfolio: https://dileep-reddy-bontha.github.io/portfolio/
- LinkedIn: https://www.linkedin.com/in/b-dileep-reddy-14a9ba342/