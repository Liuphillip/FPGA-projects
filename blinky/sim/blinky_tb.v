`timescale 1ns/1ps
module blinky_tb;
    localparam integer DIV   = 4;
    localparam integer STEPS = 10;

    reg clk = 0;
    reg rst = 1;
    wire [15:0] led;

    blinky #(.DIV(DIV)) dut (.clk(clk), .rst(rst), .led(led));

    always #5 clk = ~clk;   // 10 ns period = 100 MHz

    initial begin
        $dumpfile("build/blinky.vcd");
        $dumpvars(0, blinky_tb);

        repeat (2) @(posedge clk);
        rst <= 0;

        repeat (DIV * STEPS) @(posedge clk);
        #1;
        if (led === STEPS)
            $display("PASS: led = %0d after %0d clocks", led, DIV * STEPS);
        else
            $display("FAIL: led = %0d, expected %0d", led, STEPS);
        $finish;
    end
endmodule
