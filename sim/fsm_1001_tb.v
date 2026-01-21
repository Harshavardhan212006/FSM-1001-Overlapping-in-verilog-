module main_tb;
reg x,clk,reset;
wire z;

main dut(clk,x,reset,z);

initial begin
    clk=0; reset=1;
    #15 reset=0;
end

always #5 clk=~clk;

initial begin
    #12 x=1;
    #10 x=0;
    #10 x=0;
    #10 x=1;
    #10 x=0;
    #10 x=0;
    #10 x=1;
    #10 x=0;
    #10 x=0;
    #10 x=1;
    #10 x=1;
    #10 x=0;
    #10 $finish;
end
endmodule
