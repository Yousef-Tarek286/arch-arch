`timescale 1ns/1ps

module pc_branch_unit_tb;
    reg         clk;
    reg         reset;
    reg         Branch;
    reg         Zero;
    reg  [63:0] imm_out;
    wire [63:0] pc;

    pc_branch_unit uut (
        .clk(clk),
        .reset(reset),
        .Branch(Branch),
        .Zero(Zero),
        .imm_out(imm_out),
        .pc(pc)
    );
	 always #5 clk = ~clk;
	     initial begin
        // Initialize & Reset
        clk = 0; reset = 1; Branch = 0; Zero = 0; imm_out = 64'd0;
        #10;
        reset = 0;

        // 1. Sequential execution (PC + 4): 0 -> 4 -> 8 -> 12
        #30;

        // 2. Taken branch (Branch=1, Zero=1): 12 + (8 << 1) = 28
        Branch = 1; Zero = 1; imm_out = 64'd8;
        #10;

        // 3. Not-taken branch (Branch=1, Zero=0): 28 + 4 = 32
        Branch = 1; Zero = 0;
        #10;

        $stop;
    end
endmodule