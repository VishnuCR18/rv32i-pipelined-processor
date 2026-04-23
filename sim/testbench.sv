`timescale 1ns / 1ps

module testbench();
    logic clk, reset;
    logic [31:0] PCF, InstrF;
    logic [31:0] InstrD;
    logic [31:0] PCPlus4D;
    logic [31:0] PCPlus4E;
    logic [31:0] WriteDataM, ALUResultM;
    logic [31:0] ReadDataM;
    logic MemWriteM;
    logic [31:0] PCPlus4M;
    logic [31:0] PCPlus4W;
    logic InferEnM;  // NEW

    integer cycle_count = 0;

    // Instantiate DUT
    top dut (
        .clk(clk),
        .reset(reset),
        .PCF(PCF),
        .InstrF(InstrF),
        .InstrD(InstrD),
        .PCPlus4D(PCPlus4D),
        .PCPlus4E(PCPlus4E),
        .WriteDataM(WriteDataM),
        .ALUResultM(ALUResultM),
        .ReadDataM(ReadDataM),
        .MemWriteM(MemWriteM),
        .PCPlus4M(PCPlus4M),
        .PCPlus4W(PCPlus4W),
        .InferEnM(InferEnM)  // NEW
    );

    // Clock generation
    initial begin
        clk = 1;
        forever #5 clk = ~clk;
    end

    // Reset generation
    initial begin
        reset = 1;
        #10;
        reset = 0;
    end

    // Main simulation
    initial begin
        $display("======================================");
        $display("  RISC-V ISA Extension Demo");
        $display("  Custom INFER Instruction Test");
        $display("  Opcode: 0001011 (custom-0)");
        $display("======================================");
        $display("Cycle | PC       | Instr    | InferEn | Stage");
        $display("------|----------|----------|---------|------");
    end

    always @(posedge clk) begin
        if (!reset) begin
            cycle_count = cycle_count + 1;
            $display("%5d | %8h | %8h | %7b | %s",
                cycle_count, PCF, InstrF, InferEnM,
                InferEnM ? "*** INFER TRIGGERED -> Accelerator ***" : "normal");
        end
    end

    // Detect INFER instruction
    always @(posedge clk) begin
        if (!reset && InferEnM) begin
            $display("");
            $display(">>> INFERENCE TRIGGERED at cycle %0d", cycle_count);
            $display(">>> RISC-V decoded custom opcode 0001011");
            $display(">>> MiniSqueezeNet accelerator activated via AXI");
            $display("");
        end
    end

    initial begin
        #500;
        $display("======================================");
        $display("Simulation Complete");
        $display("Total cycles: %0d", cycle_count);
        $finish;
    end

    initial begin
        #1000;
        $display("TIMEOUT");
        $finish;
    end

endmodule