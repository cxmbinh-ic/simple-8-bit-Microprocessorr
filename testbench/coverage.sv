class cpu_coverage;
    transaction tr;

    // 1. Khai báo hàm sample nhận 2 tham số: op và dest
    covergroup cg_cpu with function sample(bit [3:0] op, bit [1:0] dest);
        
        // Sửa ở đây: Dùng biến 'op' thay vì 'tr.opcode'
        cp_opcode: coverpoint op {
            bins op_add   = {4'b0001};
            bins op_sub   = {4'b0010};
            bins op_load  = {4'b0011};
            bins op_store = {4'b0100};
            bins op_jump  = {4'b0101};
            bins op_loadi = {4'b0110};
        }

        // Sửa ở đây: Dùng biến 'dest' thay vì 'tr.add_c'
        cp_dest_reg: coverpoint dest {
            bins reg0 = {2'b00};
            bins reg1 = {2'b01};
            bins reg2 = {2'b10};
            bins reg3 = {2'b11};
        }

        cx_op_reg: cross cp_opcode, cp_dest_reg;
    endgroup

    function new();
        cg_cpu = new(); 
    endfunction

    function void sample(transaction t);
        this.tr = t;
        // Sửa ở đây: Truyền dữ liệu thực tế vào hàm sample của covergroup
        if (t != null) begin
            cg_cpu.sample(t.opcode, t.add_c); 
        end
    endfunction
    
    function void print_cov();
        $display("========================================");
        $display("        FUNCTIONAL COVERAGE: %0.2f %%", cg_cpu.get_inst_coverage());
        $display("========================================");
    endfunction
endclass
