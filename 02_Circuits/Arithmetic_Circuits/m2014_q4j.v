module top_module (
    input [3:0] x,
    input [3:0] y, 
    output [4:0] sum
   );
    wire [3:0] c;
    assign c[0] = 1'b0;
    FA FA1 (
        .x(x[0]),
        .y(y[0]),
        .cin(c[0]),
        .sum(sum[0]),
        .cout(c[1])
    );
    FA FA2 (
        .x(x[1]),
        .y(y[1]),
        .cin(c[1]),
        .sum(sum[1]),
        .cout(c[2])
    );
    FA FA3 (
        .x(x[2]),
        .y(y[2]),
        .cin(c[2]),
        .sum(sum[2]),
        .cout(c[3])
    );
    FA FA4 (
        .x(x[3]),
        .y(y[3]),
        .cin(c[3]),
        .sum(sum[3]),
        .cout(sum[4])
    );   

endmodule
module FA ( 
    input x,
    input y,
    input cin,
    output sum,
    output cout
    ); 
    assign sum = x ^ y ^ cin;
    assign cout = ( x & y ) | ( y & cin ) | ( cin & x);
endmodule   
    
