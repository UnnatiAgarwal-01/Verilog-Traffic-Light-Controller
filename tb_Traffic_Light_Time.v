`timescale 1ns / 1ps

module timer_testbench;

    reg clk;
    reg clr;

    wire [5:0] lights;

    // Instantiate the traffic light controller
    Traffic_Light_Time uut (
        .clk(clk),
        .clr(clr),
        .lights(lights)
    );

    // Generate clock
    always #5 clk = ~clk;

    // Test sequence
    initial
begin
    $dumpfile("waveform.vcd");
    $dumpvars(0, timer_testbench);

    clk = 0;
    clr = 1;

        #20;
        clr = 0;

        // Run simulation for all six states
        #450;

        $finish;
    end

endmodule