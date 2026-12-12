module tb_regs;
    reg         clk = 0;
    reg         reg_write;
    reg  [4:0]  read_register_1, read_register_2, write_register;
    reg  [63:0] write_data;
    wire [63:0] A, B;

    always #5 clk = ~clk;

    registers uut (
        .clk(clk),
        .reg_write(reg_write),
        .read_register_1(read_register_1),
        .read_register_2(read_register_2),
        .write_register(write_register),
        .write_data(write_data),
        .A(A),
        .B(B)
    );

    initial begin
        reg_write = 1; write_register = 0; write_data = 64'd123; #10;
        write_register = 2; write_data = 64'd456; #10;           
        reg_write = 0; write_register = 2; write_data = 64'd999; #10; 

        read_register_1 = 0;
        read_register_2 = 2;
        #5;
        $display("A (x0)=%0d, B (x2)=%0d", A, B);
        $finish;
    end
endmodule