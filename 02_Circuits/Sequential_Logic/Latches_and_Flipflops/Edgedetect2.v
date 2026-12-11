module top_module (
    input clk,
    input [7:0] in,
    output reg [7:0] anyedge
);

    reg [7:0] in_d;
    wire [7:0] edge_detect;

    // Delaying input by 1 clock cycle
    always @(posedge clk) begin
        in_d <= in;
    end

    // Detecting any edge
    assign edge_detect = in ^ in_d;

    // Registering the detected edge
    always @(posedge clk) begin
        anyedge <= edge_detect;
    end

endmodule
