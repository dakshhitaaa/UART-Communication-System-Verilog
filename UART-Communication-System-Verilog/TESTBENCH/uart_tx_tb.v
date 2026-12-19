`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/16/2026 11:36:07 PM
// Design Name: 
// Module Name: uart_tx_tb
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



`timescale 1ns/1ps

module uart_tx_tb;

    reg clk;
    reg rst;
    reg baud_tick;
    reg tx_start;
    reg [7:0] data_in;

    wire tx;
    wire tx_busy;
    wire tx_done;

    // DUT instantiation
    uart_tx uut (
        .clk(clk),
        .rst(rst),
        .baud_tick(baud_tick),
        .tx_start(tx_start),
        .data_in(data_in),
        .tx(tx),
        .tx_busy(tx_busy),
        .tx_done(tx_done)
    );

    // 50 MHz clock
    always #10 clk = ~clk;

    // Generate baud tick every 20 clock cycles
    initial begin
        baud_tick = 0;

        forever begin
            repeat(20) @(posedge clk);
            baud_tick = 1;

            @(posedge clk);
            baud_tick = 0;
        end
    end

    // Test sequence
    initial begin

        clk = 0;
        rst = 1;
        tx_start = 0;
        data_in = 8'h00;

        #100;
        rst = 0;

        // Load data A
        @(negedge clk);
        data_in = 8'h41;
        tx_start = 1;

        @(negedge clk);
        tx_start = 0;

        // Wait for transmission to finish
        wait(tx_done == 1);

        #100;

        $finish;

    end

endmodule
