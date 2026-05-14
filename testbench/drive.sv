
class cpu_driver;
    virtual cpu_if.tb vif;
    function new(virtual cpu_if.tb vif);
        this.vif = vif;
    endfunction
    task run();
        transaction tr;
        $display("[DRIVER] Waking up the CPU...");

        // 1. Assert Reset
        vif.cb_driver.reset <= 1;

        // 2. Wait for 2 clock edges
        repeat(2) @(vif.cb_driver);

        // 3. De-assert Reset
        vif.cb_driver.reset <= 0;

        $display("[DRIVER] CPU Reset Complete. Starting transaction push!");
        // 4. push the data from transaction to cpu
        for(int i=0 ; i<20; i++) begin
            tr = new();
            if(tr.randomize()) begin
                tr.display();
                @(vif.cb_driver);
                vif.cb_driver.intructions <= tr.intructions;
            end
            else begin
                $display (" ERROR, randomize failed");
            end
        end
        $display(" finish randomize 20 intructions");
    endtask
endclass
