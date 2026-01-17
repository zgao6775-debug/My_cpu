

module SHOW_ON_LED(
    input clk,
    input [31:0] alu_r,
    output reg[15:0] led
    );
    always@(posedge clk)
	       led<=alu_r[15:0];
endmodule
