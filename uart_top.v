`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 28.09.2025 15:43:46
// Design Name: 
// Module Name: uart_top
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////
module uart_top(input rst,
input [7:0]data_in,
input wr_en,clk,
input rdy_clr,
output rdy,busy,
output [7:0]data_out
    );
wire rx_clk_en; // collecting output brg rx_enb 
wire tx_clk_en; // connecting the output of brg tx_enb
wire tx_temp; // connect the output of tx mod
baud_rate_gen bg(clk,rst, rx_clk_en,tx_clk_en);
uart_tx_fifo us( clk,wr_enb,tx_clk_en,rst,data_in,tx_temp,busy );
uart_rx_fifo(clk,rst,tx_temp,rdy_clr,rx_clk_en,rdy,data_out);

endmodule


