
class cpu_monitor;
    virtual cpu_if.tb vif;

    mailbox mbx;
    function new(virtual cpu_if.tb vif, mailbox mbx);
        this.vif = vif;
        this.mbx = mbx;
    endfunction

    task run();
        transaction tr;
        forever begin
            @(vif.cb_monitor);
            if(vif.cb_monitor.reset == 0) begin
                tr = new();
                tr.opcode      = vif.cb_monitor.intructions[15:12];
                tr.add_a       = vif.cb_monitor.intructions[11:10];
                tr.add_b       = vif.cb_monitor.intructions[9:8];
                tr.add_c       = vif.cb_monitor.intructions[7:6];
                tr.enable      = vif.cb_monitor.intructions[5];
                tr.out_a       = vif.cb_monitor.wire_a;
                tr.out_b       = vif.cb_monitor.wire_b;
                tr.out_c       = vif.cb_monitor.wire_c; // Bắt kết quả c [cite: 10, 33]
                mbx.put(tr); // Đẩy vào mailbox cho Scoreboard
            end
        end
    endtask

endclass

