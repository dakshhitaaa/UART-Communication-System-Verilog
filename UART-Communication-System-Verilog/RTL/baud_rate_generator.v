`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/16/2026 12:53:45 PM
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



module baud_rate_generator (
    input wire clk,
    input wire rst,
    output reg baud_tick
);

    parameter CLK_FREQ = 50000000;
    parameter BAUD_RATE = 9600;

    localparam integer CLKS_PER_BIT = CLK_FREQ / BAUD_RATE;

    reg [31:0] counter;

    always @(posedge clk or posedge rst) begin

        if (rst) begin
            counter <= 0;
            baud_tick <= 0;
        end

        else begin
            if (counter == CLKS_PER_BIT - 1) begin
                counter <= 0;
                baud_tick <= 1;
            end

            else begin
                counter <= counter + 1;
                baud_tick <= 0;
            end
        end

    end

endmodule
