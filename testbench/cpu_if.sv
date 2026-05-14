
interface cpu_if(input logic clk);
logic reset;
logic [1:0] current_pc;
logic [15:0] intructions;
logic [7:0] wire_a;
logic [7:0] wire_b;
logic [7:0] wire_c;
clocking cb_driver @(posedge clk);
    default input #1step output #1ns;
    output reset;
    output intructions;
endclocking
clocking cb_monitor @(posedge clk);
    default input #1step output #1ns;
    input reset, current_pc, intructions, wire_a, wire_b,wire_c;
endclocking

modport cpu(input reset, output current_pc, intructions, wire_a, wire_b,wire_c);
modport tb(clocking cb_driver, clocking cb_monitor);
endinterface
