interface uart_if;

    logic clk;
    logic rst;

    logic start;
    logic [7:0] data_in;

    logic tx;
    logic busy;

endinterface
