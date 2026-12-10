# 16-bit Hybrid Reversible Carry Select Adder (CSLA) using Quantum Gates

A square-root reversible carry select adder built from reversible (quantum) gates, modeled in Verilog, validated on FPGA and analyzed at transistor level with Cadence tools.

## Idea

Existing square-root reversible CSLAs use a ripple carry adder (RCA) block for both carry-in cases (Cin = 0 and Cin = 1). This design keeps a compact 2-bit RCA for Cin = 0 and replaces the Cin = 1 block with a **Reversible Binary Excess-1 Converter (RBEC)** built from Peres and Feynman gates. The aim is to cut quantum cost, ancillary inputs and garbage outputs while keeping the delay low.

- **Architecture:** square-root structure made of sequential 2-bit, 3-bit, 4-bit and 5-bit CSLA blocks
- **Gates:** Peres and Feynman (CNOT) gates
- **Metrics considered:** quantum cost, garbage outputs, ancillary inputs, delay
- **Implementation:** Verilog HDL, FPGA validation, Cadence transistor-level analysis

## Source code

[CSLA.v](CSLA.v) - Verilog for the 16-bit square-root CSLA with registered outputs (clock and asynchronous reset).

| Module | Role |
|---|---|
| `HNG` | Full adder (behavioral model of the HNG gate's sum and carry) |
| `COG` | 2:1 multiplexer (behavioral model of the COG gate's selection) |
| `rca_2bit` to `rca_5bit` | Ripple carry adders built from `HNG` |
| `csla_2bit` to `csla_5bit` | Carry select blocks |
| `CSLA` | Top level: 2 (RCA) + 2 + 3 + 4 + 5 = 16 bits |

This code uses two ripple carry adders (Cin = 0 and Cin = 1) in each carry select block. The RBEC replacement for the Cin = 1 path, described above and in the paper, is not part of this file.

## Paper

[16-bit-CSLA-using-quantum-gates.docx](16-bit-CSLA-using-quantum-gates.docx) - full write-up with background on reversible gates, related work and the proposed architecture.

## Author

B. Dileep Reddy, B.Tech ECE (VLSI), QIS College of Engineering and Technology

- Portfolio: https://dileep-reddy-bontha.github.io/portfolio/
- LinkedIn: https://www.linkedin.com/in/b-dileep-reddy-14a9ba342/