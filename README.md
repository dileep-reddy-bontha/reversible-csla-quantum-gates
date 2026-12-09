# 16-bit Hybrid Reversible Carry Select Adder (CSLA) using Quantum Gates

A square-root reversible carry select adder built from reversible (quantum) gates, modeled in Verilog, validated on FPGA and analyzed at transistor level with Cadence tools.

## Idea

Existing square-root reversible CSLAs use a ripple carry adder (RCA) block for both carry-in cases (Cin = 0 and Cin = 1). This design keeps a compact 2-bit RCA for Cin = 0 and replaces the Cin = 1 block with a **Reversible Binary Excess-1 Converter (RBEC)** built from Peres and Feynman gates. The aim is to cut quantum cost, ancillary inputs and garbage outputs while keeping the delay low.

- **Architecture:** square-root structure made of sequential 2-bit, 3-bit, 4-bit and 5-bit CSLA blocks
- **Gates:** Peres and Feynman (CNOT) gates
- **Metrics considered:** quantum cost, garbage outputs, ancillary inputs, delay
- **Implementation:** Verilog HDL, FPGA validation, Cadence transistor-level analysis

## Paper

[16-bit-CSLA-using-quantum-gates.docx](16-bit-CSLA-using-quantum-gates.docx) - full write-up with background on reversible gates, related work and the proposed architecture.

## Author

B. Dileep Reddy, B.Tech ECE (VLSI), QIS College of Engineering and Technology

- Portfolio: https://dileep-reddy-bontha.github.io/portfolio/
- LinkedIn: https://www.linkedin.com/in/b-dileep-reddy-14a9ba342/