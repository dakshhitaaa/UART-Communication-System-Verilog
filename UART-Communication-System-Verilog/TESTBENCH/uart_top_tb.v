
`timescale 1ns/1ps

module uart_top_tb;

    reg clk;
    reg rst;
    reg tx_start;
    reg [7:0] data_in;

    wire tx_serial;
    wire [7:0] rx_data;
    wire tx_busy;
    wire tx_done;
    wire rx_done;

    uart_top uut (
        .clk(clk),
        .rst(rst),
        .tx_start(tx_start),
        .data_in(data_in),
        .tx_serial(tx_serial),
        .rx_data(rx_data),
        .tx_busy(tx_busy),
        .tx_done(tx_done),
        .rx_done(rx_done)
    );

    // 50 MHz clock
    always #10 clk = ~clk;

    initial begin
        clk = 0;
        rst = 1;
        tx_start = 0;
        data_in = 8'b00000000;

        #100;
        rst = 0;

        #100;
        data_in = 8'b10110010;
        tx_start = 1;

        #20;
        tx_start = 0;

        wait(rx_done == 1);

        #20;

        $display("Transmitted Data = %b", data_in);
        $display("Received Data    = %b", rx_data);

        if (rx_data == 8'b10110010)
            $display("UART LOOPBACK SUCCESS!");
        else
            $display("UART LOOPBACK FAILED!");

        #100;
        $finish;
    end

endmodule

