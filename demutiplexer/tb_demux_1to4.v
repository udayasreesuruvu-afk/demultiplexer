`timescale 1ns/1ps

module tb_demux_1to4;

    reg data_in;
    reg [1:0] sel;

    wire y0;
    wire y1;
    wire y2;
    wire y3;

    // DUT
    demux_1to4 dut (
        .data_in(data_in),
        .sel(sel),
        .y0(y0),
        .y1(y1),
        .y2(y2),
        .y3(y3)
    );

    // Waveform generation
    initial begin
        $dumpfile("demux_1to4.vcd");
        $dumpvars(0, tb_demux_1to4);
    end

    // Test sequence
    initial begin

        $display("==========================================");
        $display("       1-to-4 DEMULTIPLEXER TEST");
        $display("==========================================");

        $display("Time\tData\tSel\tY0 Y1 Y2 Y3");
        $display("------------------------------------------");

        // Test 1
        data_in = 1'b0;
        sel = 2'b00;
        #10;

        $display(
            "%0t\t%b\t%b\t%b  %b  %b  %b",
            $time, data_in, sel, y0, y1, y2, y3
        );

        // Test 2
        data_in = 1'b1;
        sel = 2'b00;
        #10;

        $display(
            "%0t\t%b\t%b\t%b  %b  %b  %b",
            $time, data_in, sel, y0, y1, y2, y3
        );

        // Test 3
        data_in = 1'b1;
        sel = 2'b01;
        #10;

        $display(
            "%0t\t%b\t%b\t%b  %b  %b  %b",
            $time, data_in, sel, y0, y1, y2, y3
        );

        // Test 4
        data_in = 1'b1;
        sel = 2'b10;
        #10;

        $display(
            "%0t\t%b\t%b\t%b  %b  %b  %b",
            $time, data_in, sel, y0, y1, y2, y3
        );

        // Test 5
        data_in = 1'b1;
        sel = 2'b11;
        #10;

        $display(
            "%0t\t%b\t%b\t%b  %b  %b  %b",
            $time, data_in, sel, y0, y1, y2, y3
        );

        // Test 6
        data_in = 1'b0;
        sel = 2'b10;
        #10;

        $display(
            "%0t\t%b\t%b\t%b  %b  %b  %b",
            $time, data_in, sel, y0, y1, y2, y3
        );

        $display("------------------------------------------");
        $display("Simulation completed successfully.");
        $display("==========================================");

        $finish;
    end

endmodule