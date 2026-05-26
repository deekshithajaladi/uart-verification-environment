class driver;

    virtual uart_if vif;

    function new(virtual uart_if vif);

        this.vif = vif;

    endfunction

    task send_byte(bit [7:0] data);

        @(posedge vif.clk);

        vif.data_in <= data;
        vif.start <= 1;

        @(posedge vif.clk);

        vif.start <= 0;

    endtask

    task send_corrupted_byte(bit [7:0] data);

        @(posedge vif.clk);

        vif.data_in <= data;
        vif.start <= 1;

        @(posedge vif.clk);

        vif.start <= 0;

        @(posedge vif.clk);

        vif.tx <= 1'b0;

        $display("DRIVER: Injected framing error at time %0t",
                 $time);

    endtask

endclass