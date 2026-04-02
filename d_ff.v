module d_ff(
            clk,rst,
            d,q
            );

    input clk;
    input rst;
    input [4:0] d;
    output reg [4:0] q;

    always @(posedge clk)
        begin
            if(!rst)
                begin
                    q<=0;
                end
            else
                begin
                    q<=d;
                end
        end

endmodule
