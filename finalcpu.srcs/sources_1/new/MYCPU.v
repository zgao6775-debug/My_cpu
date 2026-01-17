
`include "defines.v"

module MYCPU(
	input											clk,
	input 										rst,
	input	wire										clk_real,
	output wire[3:0]   an1,
	output wire[7:0]   seg1,
	output wire[3:0]   an2,
	output wire[7:0]   seg2,
	output wire[15:0]  led
);

  //Á¬½ÓÖ¸Áî´æ´¢Æ÷
  wire[`InstAddrBus] inst_addr;
  wire[`InstBus] inst;
  wire rom_ce;
  wire mem_we_i;
  wire[`RegBus] mem_addr_i;
  wire[`RegBus] mem_data_i;
  wire[`RegBus] mem_data_o;
  wire[3:0] mem_sel_i;   
  wire mem_ce_i; 
  
 

 CPU CPU0(
		.clk(clk),
		.rst(rst),
	
		.rom_addr_o(inst_addr),
		.rom_data_i(inst),
		.rom_ce_o(rom_ce),

		.ram_we_o(mem_we_i),
		.ram_addr_o(mem_addr_i),
		.ram_sel_o(mem_sel_i),
		.ram_data_o(mem_data_i),
		.ram_data_i(mem_data_o),
		.ram_ce_o(mem_ce_i),
		.seg1(seg1),
		.seg2(seg2),
		.an1(an1),
		.an2(an2),
		.led(led),
		.clk_real(clk_real)
	);
	
	INSTROM INSTROM0(
		.ce(rom_ce),
		.addr(inst_addr),
		.inst(inst)	
		
	);

	DATARAM DATARAM0(
		.clk(clk),
		.ce(mem_ce_i),
		.we(mem_we_i),
		.addr(mem_addr_i),
		.sel(mem_sel_i),
		.data_i(mem_data_i),
		.data_o(mem_data_o)	
	
	);

endmodule