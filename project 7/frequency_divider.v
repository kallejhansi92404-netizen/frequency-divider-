module frequency_divider #(
    parameter DIVIDE_BY = 10
)(
    input  wire clk_in,
    input  wire reset,
    output reg  clk_out
);

    // Counter width
    localparam COUNTER_WIDTH = $clog2(DIVIDE_BY);

    reg [COUNTER_WIDTH-1:0] counter;

    always @(posedge clk_in or posedge reset) begin
        if (reset) begin
            counter <= 0;
            clk_out <= 1'b0;
        end
        else begin
            if (counter == (DIVIDE_BY/2 - 1)) begin
                counter <= 0;
                clk_out <= ~clk_out;
            end
            else begin
                counter <= counter + 1'b1;
            end
        end
    end

endmodule