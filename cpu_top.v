
`include "pc.v"
`include "rf.v"
`include "alu.v"
module cpu_top(
    input clk,
    input reset,
    input [15:0] intructions
);
    // Internal wires that the designer made
    wire [1:0] current_pc;
    wire [7:0] wire_a;
    wire [7:0] wire_b;
    wire [7:0] wire_c;

pc program_counter(
    .clk(clk),
    .reset(reset),
    .pc_load(intructions[4]),
    .jump_add(intructions[3:2]),
    .pc(current_pc));


rf register_file(
    .add_a(intructions[11:10]),
    .add_b(intructions[9:8]),
    .add_c(intructions[7:6]),
    .opcode(intructions[15:12]),
    .clk(clk),
    .reset(reset),
    .enable(intructions[5]),

    .a_out(wire_a),
    .b_out(wire_b),
    .c_out(wire_c));

endmodule
