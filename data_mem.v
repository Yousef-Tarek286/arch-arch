module data_mem (
    input  wire        clk,
    input  wire        MemRead,
    input  wire        MemWrite,
    input  wire [63:0] addr,
    input  wire [63:0] write_data,
    output wire [63:0] read_data
);

    reg [63:0] mem [0:255];

    // Synchronous write (sd)
    always @(posedge clk) begin
        if (MemWrite)
            mem[addr[10:3]] <= write_data;
    end

    // Asynchronous read (ld)
    assign read_data = (MemRead) ? mem[addr[10:3]] : 64'd0;

endmodule