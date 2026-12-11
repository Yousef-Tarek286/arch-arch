module pc_branch_unit (
    input  wire        clk,
    input  wire        reset,
    input  wire        Branch,
    input  wire        Zero,
    input  wire [63:0] imm_out,
    output reg  [63:0] pc
);
    wire [63:0] pc_plus_4;
    wire [63:0] branch_target;
    wire [63:0] pc_next;
    wire        PCSrc;
	 assign pc_plus_4     = pc + 64'd4;
    assign branch_target = pc + (imm_out << 1);
    assign PCSrc         = Branch & Zero;
    assign pc_next       = PCSrc ? branch_target : pc_plus_4;
	 
always @(posedge clk or posedge reset) begin
    if (reset)
        pc <= 64'd0;
    else
        pc <= pc_next;
end

endmodule