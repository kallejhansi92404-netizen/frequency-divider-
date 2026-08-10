`timescale 1ns/1ps

module frequency_divider_tb;

    reg clk_in;
    reg reset;

    wire clk_out;

    // Instantiate frequency divider
    frequency_divider #(
        .DIVIDE_BY(10)
    ) uut (
        .clk_in(clk_in),
        .reset(reset),
        .clk_out(clk_out)
    );

    // Input clock: 10 ns period = 100 MHz
    always #5 clk_in = ~clk_in;

    initial begin

        // Initialize
        clk_in = 1'b0;
        reset  = 1'b1;

        // Apply reset
        #20;
        reset = 1'b0;

        // Run simulation
        #300;

        $finish;
    end

    // Display simulation values
    initial begin
        $monitor(
            "Time = %0t ns | Reset = %b | CLK_IN = %b | CLK_OUT = %b | Counter = %d",
            $time,
            reset,
            clk_in,
            clk_out,
            uut.counter
        );
    end

endmodule