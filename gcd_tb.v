module gcd_tb();
    reg clk,rst;
    reg [31:0] m,n;
    wire done;
    reg start;
    wire [31:0] out;
    
    gcd dut(
        .m(m),
        .n(n),
        .clk(clk),
        .rst(rst),
        .start(start),
        .done(done),
        .out(out)
    );
    
    initial begin
        clk=0;
        forever #5 clk=~clk;
    end
    
    initial begin
        // Initialize all signals to a known state
        rst=1;
        start=0;
        m=0;
        n=0;
        
        #10; // Wait for 10 ns to allow the reset to take effect
        rst=0; // De-assert reset
        
        // Test case 1: m=48, n=18
        #10;
        start=1;
        m=48;
        n=18;
        
        
        #50;
        start=0; // De-assert start after one clock cycle
        
        wait(done); // Wait for the calculation to finish
        $display("GCD(48, 18) = %d. Expected: 6. Time: %0t", out, $time);
        
        // Test case 2: m=168, n=280
        #100;
        m=168;
        n=280;
        start=1;
        
        #500;
        start=0; // De-assert start
        
        wait(done);
        $display("GCD(168, 280) = %d. Expected: 56. Time: %0t", out, $time);

        #10000 $finish;
    end
endmodule