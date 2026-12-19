`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/16/2026 11:53:41 PM
// Design Name: 
// Module Name: uart_rx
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



module uart_rx (
    input wire clk,
    input wire rst,
    input wire rx,

    output reg [7:0] data_out,
    output reg rx_done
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
            data_out <= 0;
            rx_done <= 0;
        end

        else begin

            rx_done <= 0;

            case (state)

                IDLE: begin
                    clk_count <= 0;
                    bit_count <= 0;

                    if (rx == 0)
                        state <= START;
                end

                START: begin
                    if (clk_count == (CLKS_PER_BIT/2) - 1) begin
                        clk_count <= 0;

                        if (rx == 0)
                            state <= DATA;
                        else
                            state <= IDLE;
                    end
                    else begin
                        clk_count <= clk_count + 1;
                    end
                end

                DATA: begin
                    if (clk_count == CLKS_PER_BIT - 1) begin
                        clk_count <= 0;

                        shift_reg[bit_count] <= rx;

                        if (bit_count == 7) begin
                            bit_count <= 0;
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

                        if (rx == 1) begin
                            data_out <= shift_reg;
                            rx_done <= 1;
                        end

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
