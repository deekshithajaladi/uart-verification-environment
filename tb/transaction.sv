class uart_transaction;

    rand bit [7:0] data;

    function void display();
        $display("UART DATA = %h", data);
    endfunction

endclass