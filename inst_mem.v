module inst_mem (
    input  wire [63:0] addr,
    output wire [31:0] instruction
);

    reg [31:0] mem [0:255];

    initial begin
        $readmemh("inst_mem.hex", mem);
    end

    assign instruction = mem[addr[9:2]];

endmodule