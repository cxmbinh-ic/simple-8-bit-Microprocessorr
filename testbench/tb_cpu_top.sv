
`include "cpu_if.sv"
`include "transaction.sv"
`include "coverage.sv"
`include "drive.sv"
`include "monitor.sv"
`include "scoreboard.sv"
`include "cpu_env.sv"
module tb_cpu_top;
logic clk;
initial begin
    clk = 0;
end
always #10 clk = ~clk;

cpu_if cif(clk);
cpu_top dut(
    .clk(clk),
    .reset(cif.reset),
    .intructions(cif.intructions));
assign cif.wire_a = dut.wire_a;
assign cif.wire_b = dut.wire_b;
assign cif.wire_c = dut.wire_c;
assign cif.current_pc = dut.current_pc;

initial begin
    cpu_env env;
    env = new(cif);
    env.run();
    #20;
    $display("end the simulation");
end
endmodule




