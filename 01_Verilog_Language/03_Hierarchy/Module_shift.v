module top_module ( input clk, input d, output q );
    wire [1:0]w;
    my_dff m1( .d(d), .clk(clk), .q(w[0]));
    my_dff m2( .d(w[0]), .clk(clk), .q(w[1]));
    my_dff m3( .d(w[1]), .clk(clk), .q(q));           
endmodule
