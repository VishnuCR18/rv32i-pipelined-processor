module top(input logic clk, reset,
             output logic [31:0] PCF, InstrF,
             output logic [31:0] InstrD,
             output logic [31:0] PCPlus4D,
             output logic [31:0] PCPlus4E,
             output logic [31:0] WriteDataM, ALUResultM,
             output logic [31:0] ReadDataM,
             output logic MemWriteM,
             output logic [31:0] PCPlus4M,
             output logic [31:0] PCPlus4W,
             output logic InferEnM);  // NEW: triggers accelerator

  riscv riscv(clk, reset, PCF, InstrF, InstrD, PCPlus4D, PCPlus4E, MemWriteM, ALUResultM,
              WriteDataM, ReadDataM, PCPlus4M, PCPlus4W, InferEnM);  // NEW
  imem imem(PCF, InstrF);
  dmem dmem(clk, MemWriteM, ALUResultM, WriteDataM, ReadDataM);
endmodule