`timescale 1ns/1ps

module demux_1to4 (
    input  wire       data_in,
    input  wire [1:0] sel,
    output reg        y0,
    output reg        y1,
    output reg        y2,
    output reg        y3
);

    always @(*) begin

        // Default: all outputs OFF
        y0 = 1'b0;
        y1 = 1'b0;
        y2 = 1'b0;
        y3 = 1'b0;

        // Route input to selected output
        case (sel)
            2'b00: y0 = data_in;
            2'b01: y1 = data_in;
            2'b10: y2 = data_in;
            2'b11: y3 = data_in;

            default: begin
                y0 = 1'b0;
                y1 = 1'b0;
                y2 = 1'b0;
                y3 = 1'b0;
            end
        endcase
    end

endmodule