
module rf(
    input [1:0] add_a,
    input [1:0] add_b,
    input [1:0] add_c,
    input enable,
    input clk,
    input reset,
    output reg [7:0] a_out,
    output reg [7:0] b_out,
    output reg [7:0] c_out,
    output reg [2:0] zcn_out,
input [3:0] opcode);

reg [7:0] register [3:0];
reg [2:0] status_zcn;
wire [7:0] c_in;
wire [2:0] zcn_in;
wire [3:0] imm_data = {add_a,add_b};

alu rf_inside(
    .a(a_out),
    .b(b_out),
    .c(c_in),
    .zcn(zcn_in),
    .clk(clk),
    .reset(reset),
    .opcode(opcode));

always @(*) begin
    a_out = register[add_a];
    b_out = register[add_b];
  if(opcode == 4'b0110) begin
  c_out = imm_data;
  end
  else c_out = c_in;
end
end
always @(posedge clk or posedge reset) begin
    if(reset) begin
    register[0]<= 8'b0;
    register[1]<= 8'b0;
    register[2]<= 8'b0;
    register[3]<= 8'b0;
    status_zcn <= 3'b0;
end
else if(enable) begin
    if(opcode == 4'b0110) begin
        register[add_c] <= imm_data;
    end
    else begin
    register[add_c]<= c_in;
    status_zcn <= zcn_in;
end
end
else if(!enable) begin
    status_zcn <= zcn_in;
end
end

endmodule



