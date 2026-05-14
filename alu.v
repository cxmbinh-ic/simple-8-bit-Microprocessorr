
module alu(
input [7:0] a,
input [7:0] b,
input reset,
input clk,
input [3:0] opcode,
output reg [7:0] c,
output reg [2:0] zcn);//zero carry negative


localparam NOP = 4'b0000;
localparam ADD = 4'b0001;
localparam SUB = 4'b0010;
localparam LOAD = 4'b0011;
localparam STORE = 4'b0100;
localparam JUMP = 4'b0101;
localparam LOADI = 4'b0110;

always @(*) begin
c = 8'b0;
case(opcode)
NOP:{zcn[1],c} = 9'b0;
ADD: {zcn[1],c} = a+b;
SUB: {zcn[1],c} = a-b;
LOAD: {zcn[1],c} = a;
STORE:{zcn[1],c} = a;
JUMP: {zcn[1],c} = a;
default {zcn[1],c} = 9'b0;
endcase

zcn[2] = (c == 8'b0);
zcn[0] = c[7];
end

endmodule
