module top_module(
    input [31:0] a,
    input [31:0] b,
    output [31:0] sum
);
    wire [15:0] sum_lo, sum_hi0, sum_hi1, sum_hi;
    wire cout_lo;

    // Lower 16-bit adder
    add16 add_lo (
        .a    (a[15:0]),
        .b    (b[15:0]),
        .cin  (1'b0),
        .sum  (sum_lo),
        .cout (cout_lo)
    );

    // Upper 16-bit adder assuming cin = 0
    add16 add_hi0 (
        .a    (a[31:16]),
        .b    (b[31:16]),
        .cin  (1'b0),
        .sum  (sum_hi0),
        .cout ()
    );

    // Upper 16-bit adder assuming cin = 1
    add16 add_hi1 (
        .a    (a[31:16]),
        .b    (b[31:16]),
        .cin  (1'b1),
        .sum  (sum_hi1),
        .cout ()
    );

    // 16-bit 2-to-1 multiplexer
    assign sum_hi = cout_lo ? sum_hi1 : sum_hi0;
    assign sum    = {sum_hi, sum_lo};

endmodule
