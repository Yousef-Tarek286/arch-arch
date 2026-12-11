`timescale 1ns/1ps

module control_unit_tb;
    // Inputs
    reg [6:0] opcode;
    reg [2:0] func3;
    reg [6:0] func7;

    // Outputs
    wire RegWrite;
    wire MemRead;
    wire MemWrite;
    wire ALUSrc;
    wire MemToReg;
    wire Branch;
    wire [3:0] ALUControl;

    // Instantiate the Unit Under Test (UUT)
    control_unit uut (
        .opcode(opcode),
        .func3(func3),
        .func7(func7),
        .RegWrite(RegWrite),
        .MemRead(MemRead),
        .MemWrite(MemWrite),
        .ALUSrc(ALUSrc),
        .MemToReg(MemToReg),
        .Branch(Branch),
        .ALUControl(ALUControl)
    );

    initial begin
        // R-type instructions (opcode = 0110011)
        opcode = 7'b0110011; func7 = 7'b0000000; func3 = 3'b000; #10; // add
        opcode = 7'b0110011; func7 = 7'b0100000; func3 = 3'b000; #10; // sub
        opcode = 7'b0110011; func7 = 7'b0000000; func3 = 3'b001; #10; // sll
        opcode = 7'b0110011; func7 = 7'b0000000; func3 = 3'b100; #10; // xor
        opcode = 7'b0110011; func7 = 7'b0000000; func3 = 3'b101; #10; // srl
        opcode = 7'b0110011; func7 = 7'b0000000; func3 = 3'b110; #10; // or
        opcode = 7'b0110011; func7 = 7'b0000000; func3 = 3'b111; #10; // and

        // I-type instructions (opcode = 0010011)
        opcode = 7'b0010011; func7 = 7'b0000000; func3 = 3'b000; #10; // addi
        opcode = 7'b0010011; func7 = 7'b0000000; func3 = 3'b111; #10; // andi
        opcode = 7'b0010011; func7 = 7'b0000000; func3 = 3'b110; #10; // ori
        opcode = 7'b0010011; func7 = 7'b0000000; func3 = 3'b100; #10; // xori
        opcode = 7'b0010011; func7 = 7'b0000000; func3 = 3'b001; #10; // slli
        opcode = 7'b0010011; func7 = 7'b0000000; func3 = 3'b101; #10; // srli

        // Load (ld)
        opcode = 7'b0000011; func3 = 3'b011; func7 = 7'b0000000; #10;

        // Store (sd)
        opcode = 7'b0100011; func3 = 3'b011; func7 = 7'b0000000; #10;

        // Branch (beq, blt)
        opcode = 7'b1100011; func3 = 3'b000; func7 = 7'b0000000; #10; // beq
        opcode = 7'b1100011; func3 = 3'b100; func7 = 7'b0000000; #10; // blt

        $stop;
    end
endmodule