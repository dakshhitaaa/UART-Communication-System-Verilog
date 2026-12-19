`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/19/2026 01:54:51 PM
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



module uart_top (
    input wire clk,
    input wire rst,
    input wire tx_start,
    input wire [7:0] data_in,

    output wire tx_serial,
    output wire [7:0] rx_data,
    output wire tx_busy,
    output wire tx_done,
    output wire rx_done
);

    // UART Transmitter
    uart_tx transmitter (
        .clk(clk),
        .rst(rst),
        .tx_start(tx_start),
        .data_in(data_in),
        .tx(tx_serial),
        .tx_busy(tx_busy),
        .tx_done(tx_done)
    );

    // UART Receiver
    uart_rx receiver (
        .clk(clk),
        .rst(rst),
        .rx(tx_serial),
        .data_out(rx_data),
        .rx_done(rx_done)
    );

endmodule


