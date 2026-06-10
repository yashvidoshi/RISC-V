module single_cycle_top_tb;
reg clk=1'b1,rst;

single_cycle_top dut (.rst(rst), .clk(clk));

initial begin
    $dumpfile("single_cycle.vcd");
    $dumpvars;
end

initial begin
    clk = 0;
end

always #50 clk = ~clk;

initial begin
    rst=1'b0;
    #100;

    rst=1'b1;
    #300;
    $finish;
end
endmodule