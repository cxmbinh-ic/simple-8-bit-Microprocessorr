
class transaction;
    //RANDOM BIT
    rand bit [3:0] opcode;
    rand bit [1:0] add_a;
    rand bit [1:0] add_b;
    rand bit [1:0] add_c;
    rand bit       enable;
    rand bit       pc_load;
    rand bit [1:0] jump_add;
    bit [15:0] intructions;
    bit [7:0] out_a,out_b,out_c;
    //constraint
    constraint valid_opcode{opcode>=4'b0001;opcode<=4'b0110;}
    constraint default_control{enable == 1; pc_load == 0;}
    //post-randomize
    function void post_randomize();
        intructions = {opcode, add_a, add_b, add_c, enable, pc_load, jump_add, 2'b00};
    endfunction
    //display_method
    function void display(string name = "Transaction");
        $display("----------------------------------------");
        $display("[%s] Opcode: %b | a: reg[%0d] | b: reg[%0d] | c: reg[%0d]",
                 name, opcode, add_a, add_b, add_c);
        $display("[%s] data 16-bit: %b", name, intructions);
        $display("----------------------------------------");
    endfunction

endclass
