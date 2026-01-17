
`timescale 1ns / 1ps
`include "defines.v"

module INSTROM(

//	input	wire										clk,
	input wire										ce,
	input wire[`InstAddrBus]			addr,
	output reg[`InstBus]					inst,
	output reg[15:0] ins
	
);

	reg[`InstBus]  inst_mem[0:`InstMemNum-1];

	initial $readmemh ( "inst_rom.data", inst_mem );
	

	always @ (*) begin
	   
		if (ce == `ChipDisable) begin
			inst <= `ZeroWord;
			ins <= 16'b0000;
	  end else begin
		  inst <= inst_mem[addr[`InstMemNumLog2+1:2]];
		  ins <= inst_mem[addr[`InstMemNumLog2+1:2]][15:0];
		end
		
	end

endmodule