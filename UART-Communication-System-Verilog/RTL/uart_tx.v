`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/16/2026 02:00:30 PM
// Design Name: 
// Module Name: uart_tx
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


module uart_tx (
    input wire clk,
    input wire rst,
    input wire tx_start,
    input wire [7:0] data_in,

    output reg tx,
    output reg tx_busy,
    output reg tx_done
);

    parameter CLKS_PER_BIT = 5208;

    localparam IDLE  = 2'b00;
    localparam START = 2'b01;
    localparam DATA  = 2'b10;
    localparam STOP  = 2'b11;

    reg [1:0] state;
    reg [12:0] clk_count;
    reg [2:0] bit_count;
    reg [7:0] shift_reg;

    always @(posedge clk or posedge rst) begin

        if (rst) begin
            state <= IDLE;
            clk_count <= 0;
            bit_count <= 0;
            shift_reg <= 0;
            tx <= 1'b1;
            tx_busy <= 0;
            tx_done <= 0;
        end

        else begin

            tx_done <= 0;

            case (state)

                IDLE: begin
                    tx <= 1'b1;
                    tx_busy <= 0;
                    clk_count <= 0;
                    bit_count <= 0;

                    if (tx_start) begin
                        shift_reg <= data_in;
                        tx <= 1'b0;
                        tx_busy <= 1;
                        state <= START;
                    end
                end

                START: begin
                    if (clk_count == CLKS_PER_BIT - 1) begin
                        clk_count <= 0;
                        tx <= shift_reg[0];
                        shift_reg <= shift_reg >> 1;
                        bit_count <= 1;
                        state <= DATA;
                    end
                    else begin
                        clk_count <= clk_count + 1;
                    end
                end

                DATA: begin
                    if (clk_count == CLKS_PER_BIT - 1) begin
                        clk_count <= 0;

                        tx <= shift_reg[0];
                        shift_reg <= shift_reg >> 1;

                        if (bit_count == 7) begin
                            state <= STOP;
                        end
                        else begin
                            bit_count <= bit_count + 1;
                        end
                    end
                    else begin
                        clk_count <= clk_count + 1;
                    end
                end

                STOP: begin
                    if (clk_count == CLKS_PER_BIT - 1) begin
                        clk_count <= 0;
                        tx <= 1'b1;
                        tx_done <= 1;
                        tx_busy <= 0;
                        state <= IDLE;
                    end
                    else begin
                        clk_count <= clk_count + 1;
                    end
                end

            endcase
        end
    end

endmodule



