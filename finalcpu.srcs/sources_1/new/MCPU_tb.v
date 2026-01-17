

`include "defines.v"
`timescale 1ns/1ps

module MYCPU_tb();

  reg     clk;
  reg     rst;
  

       
  initial begin
    clk = 1'b0;
    forever #10  
    begin
      clk = ~clk;
    end
    
    
  end
      
  initial begin
    rst = `RstEnable;
    #50 rst= `RstDisable;
  end
       
 MYCPU MYCPU0(
		.clk(clk),
		.rst(rst)
	
	);

endmodule