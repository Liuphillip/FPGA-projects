`timescale 1ns/1ps
// LED counter: led increments once every DIV clock cycles.
// On a Basys 3 (100 MHz clock), DIV = 100_000_000 gives one step per second.
module blinky #(
    parameter integer DIV = 100_000_000
)(
    input  wire        clk,
    input  wire        rst,
    output reg  [15:0] led
);
    reg [31:0] div_cnt;

    always @(posedge clk) begin
        if (rst) begin
            div_cnt <= 32'd0;
            led     <= 16'd0;
        end else if (div_cnt == DIV - 1) begin
            div_cnt <= 32'd0;
            led     <= led + 16'd1;
        end else begin
            div_cnt <= div_cnt + 32'd1;
        end
    end
endmodule
