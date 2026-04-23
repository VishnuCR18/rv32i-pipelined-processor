module controller(input logic clk, reset,
                    // Decode stage control signals
                    input logic [6:0] opD,
                    input logic [2:0] funct3D,
                    input logic funct7b5D,
                    output logic [2:0] ImmSrcD,
                    // Execute stage control signals
                    input logic FlushE,
                    input logic ZeroE,
                    output logic PCSrcE,
                    output logic [2:0] ALUControlE,
                    output logic ALUSrcAE,
                    output logic ALUSrcBE,
                    output logic ResultSrcEb0,
                    // Memory stage control signals
                    output logic MemWriteM,
                    output logic RegWriteM,
                    // Writeback stage control signals
                    output logic RegWriteW,
                    output logic [1:0] ResultSrcW,
                    // NEW: Inference trigger output
                    output logic InferEnM);

  // pipelined control signals
  logic RegWriteD, RegWriteE;
  logic [1:0] ResultSrcD, ResultSrcE, ResultSrcM;
  logic MemWriteD, MemWriteE;
  logic JumpD, JumpE;
  logic BranchD, BranchE;
  logic [1:0] ALUOpD;
  logic [2:0] ALUControlD;
  logic ALUSrcAD, ALUSrcBD;
  // NEW: InferEn pipeline signals
  logic InferEnD, InferEnE;

  // Decode stage logic
  maindec md(opD, ResultSrcD, MemWriteD, BranchD,
             ALUSrcAD, ALUSrcBD, RegWriteD, JumpD, ImmSrcD, ALUOpD, InferEnD);
  aludec ad(opD[5], funct3D, funct7b5D, ALUOpD, ALUControlD);

  // Execute stage pipeline register (added InferEnD)
  floprc #(12) controlregE(clk, reset, FlushE,
                           {RegWriteD, ResultSrcD, MemWriteD, JumpD, BranchD,
                            ALUControlD, ALUSrcAD, ALUSrcBD, InferEnD},
                           {RegWriteE, ResultSrcE, MemWriteE, JumpE, BranchE,
                            ALUControlE, ALUSrcAE, ALUSrcBE, InferEnE});

  assign PCSrcE = (BranchE & ZeroE) | JumpE;
  assign ResultSrcEb0 = ResultSrcE[0];

  // Memory stage pipeline register (added InferEnE)
  flopr #(5) controlregM(clk, reset,
                         {RegWriteE, ResultSrcE, MemWriteE, InferEnE},
                         {RegWriteM, ResultSrcM, MemWriteM, InferEnM});

  // Writeback stage pipeline register
  flopr #(3) controlregW(clk, reset,
                         {RegWriteM, ResultSrcM},
                         {RegWriteW, ResultSrcW});
endmodule