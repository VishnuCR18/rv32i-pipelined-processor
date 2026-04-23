module maindec(input logic [6:0] op,
                 output logic [1:0] ResultSrc,
                 output logic MemWrite,
                 output logic Branch,
                 output logic ALUSrcA,
                 output logic ALUSrcB,
                 output logic RegWrite, Jump,
                 output logic [2:0] ImmSrc,
                 output logic [1:0] ALUOp,
                 output logic InferEn);  // NEW: inference trigger

  logic [13:0] controls;
  assign {RegWrite, ImmSrc, ALUSrcA, ALUSrcB, MemWrite,
          ResultSrc, Branch, ALUOp, Jump, InferEn} = controls;

  always_comb
  case(op)
    // RegWrite_ImmSrc_ALUSrcA_ALUSrcB_MemWrite_ResultSrc_Branch_ALUOp_Jump_InferEn
    7'b0000011:
      controls = 14'b1_000_0_1_0_01_0_00_0_0; // lw
    7'b0100011:
      controls = 14'b0_001_0_1_1_00_0_00_0_0; // sw
    7'b0110011:
      controls = 14'b1_xxx_0_0_0_00_0_10_0_0; // R-type
    7'b1100011:
      controls = 14'b0_010_0_0_0_00_1_01_0_0; // beq
    7'b0010011:
      controls = 14'b1_000_0_1_0_00_0_10_0_0; // I-type ALU
    7'b1101111:
      controls = 14'b1_011_0_0_0_10_0_00_1_0; // jal
    7'b0110111:
      controls = 14'b1_100_1_1_0_00_0_00_0_0; // lui
    7'b0000000:
      controls = 14'b0_000_0_0_0_00_0_00_0_0; // reset
    7'b0001011:
      controls = 14'b0_000_0_0_0_00_0_00_0_1; // INFER (custom-0)
    default:
      controls = 14'bx_xxx_x_x_x_xx_x_xx_x_x; // non-implemented
  endcase
endmodule