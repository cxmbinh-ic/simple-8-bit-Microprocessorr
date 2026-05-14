class cpu_scoreboard;
    mailbox mbx;
    // Golden Model: Software copy of the 4 registers
    bit [7:0] golden_reg [4]; 
  cpu_coverage cov;

    // 1. Declare the counter variables
    int pass_count;
    int fail_count;

    function new(mailbox mbx);
        this.mbx = mbx;
      this.cov = new();
        foreach(golden_reg[i]) golden_reg[i] = 8'h0;
        
        // 2. Initialize the counters to zero
        pass_count = 0;
        fail_count = 0;
    endfunction

    task run();
        transaction tr;
        bit [7:0] expected_c;

        forever begin
            mbx.get(tr); // Get data from Monitor
          cov.sample(tr);

            // Calculate Expected Result
            case(tr.opcode)
                4'b0001: expected_c = golden_reg[tr.add_a] + golden_reg[tr.add_b]; // ADD
                4'b0010: expected_c = golden_reg[tr.add_a] - golden_reg[tr.add_b]; // SUB
                4'b0011: expected_c = golden_reg[tr.add_a]; // LOAD
                4'b0110: expected_c = {4'b0000, tr.add_a, tr.add_b}; // LOADI
                default: expected_c = golden_reg[tr.add_a];
            endcase

            // Compare and Count
            if(tr.enable) begin
                if(tr.out_c !== expected_c) begin
                    fail_count++; // 3. Increment fail counter
                    $display("[SCOREBOARD] [FAIL] Time:%0t | Op:%b | Expected:%0d | Actual:%0d", 
                              $time, tr.opcode, expected_c, tr.out_c);
                end else begin
                    pass_count++; // 4. Increment pass counter
                    $display("[SCOREBOARD] [PASS] Time:%0t | Op:%b | Result:%0d matches!", 
                              $time, tr.opcode, tr.out_c);
                end
                
                // Update Golden Model
                golden_reg[tr.add_c] = expected_c;
            end
        end
    endtask

    // 5. Create a function to print the final results
    function void print_summary();
        $display("========================================");
        $display("          SCOREBOARD SUMMARY            ");
        $display("========================================");
        $display(" TOTAL PASS : %0d", pass_count);
        $display(" TOTAL FAIL : %0d", fail_count);
        $display("========================================");
      cov.print_cov();
    endfunction
  

endclass
