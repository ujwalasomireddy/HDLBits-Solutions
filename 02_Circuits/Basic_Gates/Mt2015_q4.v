module top_module (input x, input y, output z);
    wire [3:0] w;
    Circuit_A A1 (
        .x(x),
        .y(y),
        .z(w[0])
          );
   Circuit_B B1 (
        .x(x),
        .y(y),
       .z(w[1])
          );
   Circuit_A A2 (
        .x(x),
        .y(y),
       .z(w[2])
          );
   Circuit_B B2 (
        .x(x),
        .y(y),
       .z(w[3])
          ); 
       assign z = (w[0] | w[1]) ^ (w[2] & w[3]) ;
endmodule

module Circuit_A (input x, input y, output z);
	assign z = (x ^ y) & x;
endmodule

module Circuit_B ( input x, input y, output z );
    assign z = ~ (x ^ y);
endmodule
