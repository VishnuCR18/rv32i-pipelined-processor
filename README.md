# RV32I 5-Stage Pipelined Processor

A classical 5-stage in-order RISC-V (RV32I) processor implemented in Verilog, with forwarding, hazard detection, and a self-checking testbench running a small RV32I program end-to-end.

![ISA](https://img.shields.io/badge/ISA-RV32I-blue)
![HDL](https://img.shields.io/badge/HDL-Verilog-brightgreen)
![Tool](https://img.shields.io/badge/sim-QuestaSim-orange)

---

## Pipeline Overview

```
  IF  →  ID  →  EX  →  MEM  →  WB
 fetch  decode ALU  data-mem  writeback
        regfile     access
```

**Features:**
- 5-stage in-order pipeline (IF / ID / EX / MEM / WB)
- Forwarding from EX/MEM and MEM/WB to EX stage
- Load-use hazard detection with pipeline stall
- Control hazard handling on branch/jump (flush-on-taken)
- 32×32 register file with zero-register hardwiring
- Byte-addressable data memory with word alignment

## Implemented RV32I Instructions

| Type | Instructions |
|---|---|
| R-type | `add`, `sub`, `and`, `or`, `xor`, `sll`, `srl`, `sra`, `slt`, `sltu` |
| I-type | `addi`, `andi`, `ori`, `xori`, `slli`, `srli`, `srai`, `slti`, `sltiu`, `lw`, `lh`, `lb`, `jalr` |
| S-type | `sw`, `sh`, `sb` |
| B-type | `beq`, `bne`, `blt`, `bge`, `bltu`, `bgeu` |
| U-type | `lui`, `auipc` |
| J-type | `jal` |

*Not implemented:* `fence`, `ecall`, `ebreak`, CSR instructions.

## Verification

- **Unit tests:** testbench for ALU, register file, decoder, immediate generator
- **Integration test:** runs a small RV32I program (sum of first N integers) end-to-end in `tb/program.hex`
- **Waveform golden reference:** `reports/top_sim.png` shows forwarding + stall behavior

## Repository Structure

```
.
├── README.md
├── rtl/
│   ├── top.v
│   ├── if_stage.v
│   ├── id_stage.v
│   ├── ex_stage.v
│   ├── mem_stage.v
│   ├── wb_stage.v
│   ├── regfile.v
│   ├── alu.v
│   ├── hazard_unit.v
│   └── forwarding_unit.v
├── tb/
│   ├── top_tb.v
│   ├── program.hex              # sample RV32I program
│   └── expected_regfile.txt     # golden values for self-checking
├── scripts/
│   └── run_sim.do               # QuestaSim batch script
└── reports/
    ├── top_sim.png              # annotated waveform
    └── test_summary.txt         # pass/fail counts
```

## Running the Simulation

```bash
# QuestaSim
cd sim/
vsim -do scripts/run_sim.do

# or Icarus Verilog
iverilog -o top_tb -s top_tb rtl/*.v tb/top_tb.v
vvp top_tb
```

Expected output: all 32 register comparisons pass against `expected_regfile.txt`.

## What this project demonstrates

1. **Microarchitectural understanding** — hazards, forwarding, flush logic, data vs. control vs. structural hazards
2. **RTL hygiene** — clean module boundaries, parameterized widths, no latches, consistent blocking/non-blocking discipline
3. **Verification mindset** — self-checking testbench, not "eyeball the waveform"

## Next Steps

- [ ] Add branch predictor (2-bit saturating counter)
- [ ] FPGA port to Zedboard / Basys 3 Artix-7
- [ ] Extend to RV32IM (multiply/divide)
- [ ] Hook up to AXI4-Lite slave (see [sibling repo](../axi4-lite-slave-ram)) for peripheral access

## References

- Patterson & Hennessy, *Computer Organization and Design: RISC-V Edition* (2nd ed.)
- RISC-V Instruction Set Manual, Volume I, Unprivileged ISA

## Contact

Vishnu C R — [LinkedIn](https://linkedin.com/in/vishnu-cr-vlsi) — vishnucr9802@gmail.com
