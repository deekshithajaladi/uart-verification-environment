module tb_uart_verif;

    // Interface Instance
    uart_if vif();

    // DUT Instantiation
    uart_tx_baud dut (

        .clk(vif.clk),
        .rst(vif.rst),

        .start(vif.start),
        .data_in(vif.data_in),

        .tx(vif.tx),
        .busy(vif.busy)
    );

    // Assertions

    assertions asrt (

    .vif(vif)

);

    // Driver Handle
    driver drv;

    // Monitor Handle
    monitor mon;

    // Scoreboard Handle
    scoreboard sb;

    // Transaction Handle
    uart_transaction tr;

    // Clock Generation
    always #5 vif.clk = ~vif.clk;

    initial begin

        // Waveform Dump
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_uart_verif);

        // Initialize Signals
        vif.clk = 0;
        vif.rst = 1;

        vif.start = 0;
        vif.data_in = 0;

        // Create Objects
        drv = new(vif);

        sb = new();

        mon = new(vif, sb);

        // Start Monitor
        fork
            mon.observe();
        join_none

        // Reset
        #20;
        vif.rst = 0;

        // Random Transactions
        repeat(5) begin

            tr = new();

            void'(tr.randomize());

            tr.display();

            drv.send_byte(tr.data);

            #100;

        end

        // Error Injection
        $display("---- ERROR INJECTION TEST ----");

        drv.send_corrupted_byte(8'hAA);

        #200;

        $finish;

    end

endmodule