module assertions (

    uart_if vif

);

    property idle_tx_high;

        @(posedge vif.clk)

        (!vif.busy) |-> (vif.tx == 1'b1);

    endproperty

    assert property(idle_tx_high)

    else

        $error("ASSERTION FAILED: TX not HIGH during IDLE at time %0t",
               $time);

endmodule