`timescale 1ns/1ps

module tb_alu;
    reg  [63:0] a;
    reg  [63:0] b;
    reg  [3:0]  alu_ctrl;
    wire [63:0] result;
    wire        zero;

    alu dut (
        .a(a),
        .b(b),
        .alu_ctrl(alu_ctrl),
        .result(result),
        .zero(zero)
    );

    initial begin
        // AND (0000)
        a = 64'hFF00;
		  b = 64'h0FF0; 
		  alu_ctrl = 4'b0000;
		  #10;// wait 10 nano sec
        $display("AND : %h & %h = %h (zero=%b)", a, b, result, zero);

        // OR (0001)
        a = 64'hFF00;
		  b = 64'h0FF0;
		  alu_ctrl = 4'b0001;
		  #10;
        $display("OR  : %h | %h = %h (zero=%b)", a, b, result, zero);

        // ADD (0010)
        a = 64'd10; 
		  b = 64'd5;
		  alu_ctrl = 4'b0010;
		  #10;
        $display("ADD : %d + %d = %d (zero=%b)", a, b, result, zero);

        // XOR (0011)
        a = 64'hFF00;
		  b = 64'h0FF0; 
		  alu_ctrl = 4'b0011; 
		  #10;
        $display("XOR : %h ^ %h = %h (zero=%b)", a, b, result, zero);

        // SLL (0100)
        a = 64'd1; 
		  b = 64'd4; 
		  alu_ctrl = 4'b0100; 
		  #10;
        $display("SLL : %d << %d = %d", a, b[5:0], result);

        // SRL (0101)
        a = 64'd16; 
		  b = 64'd2; 
		  alu_ctrl = 4'b0101; 
		  #10;
        $display("SRL : %d >> %d = %d", a, b[5:0], result);

        // SUB (0110) - also tests zero flag = 1
        a = 64'd10; 
		  b = 64'd10; 
		  alu_ctrl = 4'b0110; 
		  #10;
        $display("SUB : %d - %d = %d (zero=%b)", a, b, result, zero);

        // SLT (0111) - signed: -5 < 3 -> 1
        a = -64'd5; 
		  b = 64'd3; 
		  alu_ctrl = 4'b0111;
		  #10;
        $display("SLT : %d < %d = %d", $signed(a), $signed(b), result);

        // SRA (1000) - arithmetic shift right of negative number
        a = -64'd16; 
		  b = 64'd2; 
		  alu_ctrl = 4'b1000; 
		  #10;
        $display("SRA : %d >>> %d = %d", $signed(a), b[5:0], $signed(result));

        // SLTU (1001) - unsigned: 5 < 10 -> 1
        a = 64'd5; 
		  b = 64'd10; 
		  alu_ctrl = 4'b1001; 
		  #10;
        $display("SLTU: %d < %d = %d", a, b, result);

        $finish;
    end
endmodule