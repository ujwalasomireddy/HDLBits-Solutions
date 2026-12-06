`timescale 1ns / 1ps

module top_module #(
        parameter BW = 100
      )(
        input [BW-1:0] a,
        input [BW-1:0] b,
        input cin,
        output [BW-1:0] sum,
        output cout
       );
       wire [BW:0] c;
    assign c[0] = cin;
       
       genvar i;
       
       generate
            for (i = 0; i < BW; i =i+1)
            begin : FA_inst
                    FA FA_inst (
                        .a (a[i]),
                        .b (b[i]),
                        .cin (c[i]),
                        .sum (sum[i]),
                        .cout (c[i+1])
                        );
             end
       endgenerate  
           
       assign cout = c[BW];
       
endmodule

module FA (
        input a,
        input b,
        input cin,
        output sum,
        output cout
        );
        assign sum = a ^ b ^ cin;
  		assign cout = ( a & b ) | ( b & cin ) | ( cin & a ) ;
endmodule


