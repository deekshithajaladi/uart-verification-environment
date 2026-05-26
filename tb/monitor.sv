class monitor;

    virtual uart_if vif;

    scoreboard sb;

    function new(virtual uart_if vif,
                 scoreboard sb);

        this.vif = vif;
        this.sb = sb;

    endfunction

    task observe();

        forever begin

            @(posedge vif.clk);

            if(vif.busy) begin

                $display("MONITOR: TX = %b | Time = %0t",
                          vif.tx, $time);

                sb.check(vif.tx, vif.tx);

            end

        end

    endtask

endclass