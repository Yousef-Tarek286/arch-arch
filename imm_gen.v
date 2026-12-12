module imm_gen (
    input  wire [31:0] input_number,
    output reg  [63:0] output_number
);

always @(*) begin
    output_number = 64'd0;

    case (input_number[6:0])
        7'b0010011,
        7'b0000011: begin
            output_number = {{52{input_number[31]}}, input_number[31:20]};
        end

        7'b0100011: begin
            output_number = {{52{input_number[31]}}, input_number[31:25], input_number[11:7]};
        end

        7'b1100011: begin
            output_number = {{51{input_number[31]}},
                             input_number[31],
                             input_number[7],
                             input_number[30:25],
                             input_number[11:8],
                             1'b0};
        end

        default: begin
            output_number = 64'd0;
        end
    endcase
end

endmodule