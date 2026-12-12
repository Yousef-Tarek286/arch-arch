module registers (
    input  wire        clk,
    input  wire        reg_write,
    input  wire [4:0]  read_register_1,
    input  wire [4:0]  read_register_2,
    input  wire [4:0]  write_register,
    input  wire [63:0] write_data,
    output wire [63:0] A,
    output wire [63:0] B
);

    reg [63:0] regs [0:31];

    assign A = (read_register_1 == 5'd0) ? 64'd0 : regs[read_register_1];
    assign B = (read_register_2 == 5'd0) ? 64'd0 : regs[read_register_2];

    always @(posedge clk) begin
        if (reg_write && (write_register != 5'd0)) begin
            regs[write_register] <= write_data;
        end
    end

endmodule