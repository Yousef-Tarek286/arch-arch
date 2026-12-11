module alu (
	input wire [63:0] a, // First 64-bit operand
	input wire [63:0] b,   // Second 64-bit operand
	input wire [3:0] alu_ctrl,// 4-bit operation selector
	output reg  [63:0] result,// 64-bit ALU output
	output wire        zero // 1 if result is 0,else 0
   
);
	
	always @(*) begin
        case (alu_ctrl)
            4'b0000: result = a & b;                                    // AND
            4'b0001: result = a | b;                                    // OR
            4'b0010: result = a + b;                                    // ADD
            4'b0011: result = a ^ b;                                    // XOR
            4'b0100: result = a << b[5:0];                              // SLL
            4'b0101: result = a >> b[5:0];                              // SRL
            4'b0110: result = a - b;                                    // SUB
            4'b0111: result = ($signed(a) < $signed(b)) ? 64'd1 : 64'd0; // SLT
            4'b1000: result = $signed(a) >>> b[5:0];                    // SRA
            4'b1001: result = (a < b) ? 64'd1 : 64'd0;                  // SLTU
            default: result = 64'd0;                                    // Safe default
        endcase
    end
    assign zero = (result == 64'd0);
endmodule