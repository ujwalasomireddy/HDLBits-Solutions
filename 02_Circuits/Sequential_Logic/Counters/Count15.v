module top_module #(
    parameter N = 4
)(
    input clk,
    input reset,
    output reg [N-1:0] q
);

    always @(posedge clk) begin
        if (reset)
            q <= {N{1'b0}};
        else
            q <= q + 1'b1;
    end

endmodule
