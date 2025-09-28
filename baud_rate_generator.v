`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 28.09.2025 15:41:15
// Design Name: 
// Module Name: baud_rate_generator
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
module baud_rate_gen(input clock,reset,output rx_enb,tx_enb

    );
reg [12:0] counter_tx;
reg[9:0] counter_rx;
always@(posedge clock)
    begin
        if(counter_tx == 5208)
            counter_tx = 1'b0;
        else 
            counter_tx = counter_tx + 1'b1;
        end
always@(posedge clock)
    begin
        if(counter_rx == 525)
            counter_rx =1'b0;
        else
            counter_rx = counter_rx + 1'b1;
       end
assign tx_enb =(counter_tx == 0)?1'b1:1'b0;
assign rx_enb =(counter_rx == 0)?1'b1:1'b0;

        
endmodule