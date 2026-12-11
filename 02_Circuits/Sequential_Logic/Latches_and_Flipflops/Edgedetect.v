module top_module (
    input clk,
    input [7:0] in,
    output reg [7:0] pedge
);

    reg [7:0] in_d;
    wire [7:0] rise_edge;

    // Delaying input by one clock cycle
    always @(posedge clk) begin
        in_d <= in;
    end

    // Detecting 0-to-1 transition
    assign rise_edge = in & ~in_d;

    // Registering the detected edge
    always @(posedge clk) begin
        pedge <= rise_edge;
    end

endmodule
