module top_module( 
    input [99:0] a, b,
    input cin,
    output [99:0] cout,
    output [99:0] sum 
);
    // First full adder (bit 0) uses the external cin
    fadd fa0 (
        .a(a[0]),
        .b(b[0]),
        .cin(cin),
        .sum(sum[0]),
        .cout(cout[0])
    );
    // Remaining 99 full adders chain cout[i-1] to cin
    genvar i;
    generate 
        for ( i=1; i <100 ; i = i+1) begin : fa_chain
             fadd fa (
                 .a(a[i]),
                 .b(b[i]),
                 .cin(cout[i-1]),
                 .sum(sum[i]),
                 .cout(cout[i])
              );
        end
    endgenerate

endmodule
    
module fadd( 
    input a, b, cin,
    output cout, sum 
	);
    assign sum = a ^ b ^ cin;
    assign cout = ( a & b) | ( b & cin) | ( cin & a);

endmodule
