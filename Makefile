compile:
	verilator --binary --trace \
	rtl/uart_tx_baud.sv \
	tb/uart_if.sv \
	tb/transaction.sv \
	tb/driver.sv \
	tb/scoreboard.sv \
	tb/monitor.sv \
	tb/assertions.sv \
	tb/tb_uart_verif.sv

run:
	./obj_dir/Vuart_tx_baud

wave:
	gtkwave dump.vcd

clean:
	rm -rf obj_dir dump.vcd
