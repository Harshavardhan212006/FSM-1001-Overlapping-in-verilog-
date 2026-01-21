module main(clk,x,reset,z);
input clk,x,reset;
output reg z;

parameter s0=0,s1=1,s2=2,s3=3;
reg [1:0] ps,ns;

always@(posedge clk or posedge reset)
    if(reset)
        ps <= s0;
    else
        ps <= ns;

always@(ps,x)
    case (ps)
        s0: begin z=0; ns = x ? s1 : s0; end
        s1: begin z=0; ns = x ? s1 : s2; end
        s2: begin z=0; ns = x ? s2 : s3; end
        s3: begin z = x ? 1 : 0; ns = x ? s1 : s0; end
        default: begin z=0; ns=s0; end
    endcase
endmodule
