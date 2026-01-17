`timescale 1ns / 1ps
`include "defines.v"

module IF_ID(

	input	wire										clk,
	input wire										rst,

	//来自控制模块的信息
	input wire[5:0]               stall,	

	input wire[`InstAddrBus]			if_pc,
	input wire[`InstBus]          if_inst,
	output reg[`InstAddrBus]      id_pc,
	output reg[`InstBus]          id_inst,
	output reg[15:0]              ins1,
	output reg[15:0]              ins2
	
);
	always @ (posedge clk) begin
		if (rst == `RstEnable) begin
			id_pc <= `ZeroWord;
			id_inst <= `ZeroWord;
			ins1<=16'h0000;
			ins2<=16'h0000;
		//译码暂停，执行继续	
		end else if(stall[1] == `Stop && stall[2] == `NoStop) begin
			id_pc <= `ZeroWord;
			id_inst <= `ZeroWord;	
			ins1<=16'h0000;
			ins2<=16'h0000;
	  end else if(stall[1] == `NoStop) begin
	  //译码继续，正常传递
		  id_pc <= if_pc;
		  id_inst <= if_inst;
		  ins1<=if_inst[15:0];
		  ins2<=if_inst[31:16];
		end
	end

endmodule