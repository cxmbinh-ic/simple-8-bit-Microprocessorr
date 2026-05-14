
module pc(
        input clk,
        input reset,
        input pc_load,
        input [1:0] jump_add,
        output reg [1:0] pc);

always @(posedge clk or posedge reset) begin
    if(reset) begin
        pc <= 0;
    end
    else if(pc_load) begin
        pc <= jump_add;
    end
    else if(!pc_load) begin
        pc <= pc + 2'b1;
    end
end
endmodule
