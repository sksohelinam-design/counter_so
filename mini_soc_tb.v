module mini_soc_tb;
reg clk = 0;
reg rst = 1;
reg alu_sel = 0;
reg mux_sel = 0;
wire [1:0] soc_out;
always #5clk = -clk;
mini_soc dut 9
.clk(clk),
	.rst(rst),
	.alu_sel(alu_sel),
	.mux_sel(mux_sel),
	.soc_out(soc_out)
);
initial begin
	$dubmpfile("dump.vcd");
	$dumpvars(o, mini_soc_tb);
	// Reset release
	#10 rst=0;
	//Stimulate ALU and MUX selections
	#20 alu_sel=1;
	#30 mux_sel=1;
	#40 alu_sel= 0;
	#20 mux_sel=o;
	#50 $finish;
end
endmodule

