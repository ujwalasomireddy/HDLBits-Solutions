module top_module(
    input [31:0] a,
    input [31:0] b,
    input sub,
    output [31:0] sum
);
    wire [31:0] sub1;
    assign sub1 = b ^ {32{sub}};
    wire cout;
    
    add16 add_1(
        .a    (a[15:0]),
        .b    (sub1[15:0]),
        .cin  (sub),
        .sum  (sum[15:0]),
        .cout (cout)
    );

    add16 add_2(
        .a    (a[31:16]),
        .b    (sub1[31:16]),
        .cin  (cout),
        .sum  (sum[31:16]),
        .cout ()
    );

endmodule
