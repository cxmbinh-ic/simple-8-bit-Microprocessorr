class cpu_env;
    cpu_driver    drv;
    cpu_monitor   mon;
    cpu_scoreboard scb;
    mailbox       mbx;
    virtual cpu_if.tb vif;

    function new(virtual cpu_if.tb vif);
        this.vif = vif;
        this.mbx = new(); // Tạo mailbox chung
        drv = new(vif);
        mon = new(vif, mbx); // Monitor và Scoreboard dùng chung mailbox
        scb = new(mbx);
    endfunction

    task run();
        fork
            drv.run();
            mon.run();
            scb.run();
        join_any
    endtask
endclass
