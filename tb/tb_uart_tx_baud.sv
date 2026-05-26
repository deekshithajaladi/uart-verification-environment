module tb_uart_baud_tx;

    logic clk;
    logic rst;

    logic start;
    logic [7:0] data_in;

    logic tx;
    logic busy;

    // Instantiate DUT
    uart_tx_baud dut (
        .clk(clk),
        .rst(rst),
        .start(start),
        .data_in(data_in),
        .tx(tx),
        .busy(busy)
    );

    // Clock generation
    always #5 clk = ~clk;

    initial begin

        // Enable waveform dumping
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_uart_tx);

        // Initialize signals
        clk = 0;
        rst = 1;
        start = 0;
        data_in = 8'h00;

        // Reset
        #20;
        rst = 0;

        // Send first byte
        #10;
        data_in = 8'hA5;
        start = 1;

        #10;
        start = 0;

        // Wait
        #200;

        $finish;
    end

endmodule