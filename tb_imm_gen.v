`timescale 1ns/1ps

module tb_imm_gen;
    reg  [31:0] input_number;
    wire [63:0] output_number;

    imm_gen uut (
        .input_number(input_number),
        .output_number(output_number)
    );

    initial begin
        $monitor("t=%0t | input_number=0x%08h | output_number=0x%016h (%0d)", $time, input_number, output_number, $signed(output_number));

        input_number = 32'h00000000; #10;
        input_number = 32'h00f00293; #10;
        input_number = 32'hfff00293; #10;
        input_number = 32'h00512423; #10;
        input_number = 32'hfe512e23; #10;
        input_number = 32'h00208863; #10;
        input_number = 32'h123452b7; #10;
        input_number = 32'h010000ef; #10;

        $finish;
    end
endmodule