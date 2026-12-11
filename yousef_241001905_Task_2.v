module control_unit (
  input [6:0] opcode,
  input [2:0] func3,
  input [6:0] func7,
  output reg RegWrite,
  output reg MemRead,
  output reg MemWrite,
  output reg ALUSrc,
  output reg MemToReg,
  output reg Branch,
  output reg [3:0] ALUControl
  
);
always @(*) begin
  RegWrite = 1'b0;
  MemWrite = 1'b0;
  MemRead = 1'b0;
  ALUSrc = 1'b0;
  MemToReg = 1'b0;
  Branch = 1'b0;
  ALUControl = 4'b0000;
  
  case (opcode)
    //R-type instructions
	 7'b0110011: begin
	   RegWrite = 1'b1;
		case (func3)
		  3'b000: ALUControl = (func7[5]) ? 4'b0110 : 4'b0010; //Sub : Add
		  3'b001: ALUControl = 4'b0100;// SLL
		  3'b100: ALUControl = 4'b0011;//
		  3'b101: ALUControl = 4'b0101;
		  3'b110: ALUControl = 4'b0001;
		  3'b111: ALUControl = 4'b0000;
		  default: ALUControl = 4'b1111;
		 endcase
	 end
	 //I-Type Instructions
	 7'b0010011: begin
	   ALUSrc = 1'b1;
		RegWrite = 1'b1;
		case (func3)
		  3'b000: ALUControl = 4'b0010;
		  3'b111: ALUControl = 4'b0000; // andi
        3'b110: ALUControl = 4'b0001; // ori 
        3'b100: ALUControl = 4'b0011; // xori
        3'b001: ALUControl = 4'b0100; // slli
        3'b101: ALUControl = 4'b0101; // srli 
		  default: ALUControl = 4'b0010;
		endcase
	 end
	 //Load
	 7'b0000011: begin
	   RegWrite   = 1'b1;
	   ALUSrc     = 1'b1;
	   MemRead    = 1'b1;
	   MemToReg   = 1'b1;
	   ALUControl = 4'b0010; // ADD (adding base + offset)
	 end
	 //Store
	 7'b0100011: begin
	   ALUSrc     = 1'b1;
	   MemWrite   = 1'b1;
	   ALUControl = 4'b0010; // ADD (base + offset)
	 end
	 //Branch
	 7'b1100011: begin
	   Branch = 1'b1;
	   case (func3)
	     3'b000: ALUControl = 4'b0110; // beq
	     3'b100: ALUControl = 4'b0111; // blt
	     default: ALUControl = 4'b0110;
	   endcase
	 end
	  
    default: begin
	 
	 end
	 
  endcase
end
endmodule