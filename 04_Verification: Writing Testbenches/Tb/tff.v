module top_module ();
    reg clk;
    reg reset;
    reg t;
    wire q;
    
    tff dut (
        .clk(clk),
        .reset(reset),
        .t(t),
        .q(q)
    );
    
    initial begin
        clk = 1'b0;
    end
    
    always #5 clk = ~clk;

    initial begin
        reset = 1'b1;
        t	  = 1'b0;
        #10;
        reset = 1'b0;
        #10;
        t	  = 1'b1;
        #10;
        t 	  = 1'b0;
    end

endmodule
