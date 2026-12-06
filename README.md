# FPGA Realization of FIR Filter by Efficient and Flexible Systolization using Distributed Arithmetic

A hardware implementation of a high-speed, area- and power-efficient **Finite Impulse Response (FIR) digital filter** based on the systolic Distributed Arithmetic (DA) architecture proposed by **P. K. Meher, S. Chandrasekaran, and A. Amira** (*IEEE Transactions on Signal Processing*, July 2008).

---

## 📌 Overview
Traditional Distributed Arithmetic (DA) FIR filters replace expensive hardware multipliers with Look-Up Tables (LUTs) and shift-accumulate logic, making them ideal for FPGAs. However, in conventional DA designs, memory size grows exponentially ($2^N$) as the filter order $N$ increases.

This project solves that bottleneck using **systolic decomposition ($N = P \times M$)**:
- Large DA-LUTs are partitioned across **$P$ pipelined Processing Elements (PEs)**, each using a compact **$2^M$-word LUT**.
- Hardware complexity scales **linearly** with filter order instead of exponentially.
- Choosing an LUT address width of **$M = 4$** maps each 16-word ROM directly onto standard 4-input FPGA LUT primitives, delivering the optimal balance of area, speed, dynamic power, and energy efficiency.

---

## 🏗️ Architecture Highlights
- **Multiplier-less Design:** Uses Distributed RAM (DRAM) LUTs and shift-add units instead of dedicated DSP multipliers or Block RAMs (BRAM), ensuring portability across different FPGA families.
- **1-D Linear Systolic Array:** Time-multiplexes bit-serial input samples across $P$ cascaded PEs terminated by a single Shift-Accumulate Output Cell. Produces a filtered output every $L$ clock cycles (for $L$-bit input precision) with a latency of $L + P$ cycles.
- **2-D Parallel Systolic Array:** Unrolls the computation across $L$ parallel rows of PEs terminated by Shift-Add (SA) cells to deliver one output sample per clock cycle ($L\times$ higher throughput).
- **Flexible Area-Time Tradeoff:** Easily parameterized for filter order ($N$), LUT address length ($M$), and sample word width ($L$).

---

## 🛠️ Tools & Configuration
- **HDL:** [Verilog / SystemVerilog / VHDL]
- **EDA Toolchain:** [Xilinx Vivado / ISE / ModelSim]
- **Target FPGA:** [Your FPGA Board / Part Number]
- **Configurable Parameters:**
  - `N`: Filter order (e.g., `8`, `16`, `32`, `64`)
  - `M`: LUT address size (`2`, `4`, or `8` — **`4` is optimal**)
  - `L`: Input sample bit-width (e.g., `8` or `16`)

---

## 🚀 Getting Started
1. **Clone the repository:**
   ```bash
   git clone [https://github.com/vivek25152006-ui/FPGA-Realization-of-FIR-filter-by-efficient-systolization-using-Distributed-Arithmetic.git](https://github.com/vivek25152006-ui/FPGA-Realization-of-FIR-filter-by-efficient-systolization-using-Distributed-Arithmetic.git)
   cd FPGA-Realization-of-FIR-filter-by-efficient-systolization-using-Distributed-Arithmetic
