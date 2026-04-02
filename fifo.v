module fifo(
            wclk,wrst,
            rclk,rrst,
            we,re,
            wptr,rptr,
            full,empty,
            data_in,
            data_out
            );

    input wclk;
    input wrst;

    input rclk;
    input rrst;
    
    input we;
    input re;

    input [4:0] wptr;
    input [4:0] rptr;
    
    input full;
    input empty;

    input [7:0] data_in;

    output reg [7:0] data_out;
    
    
    reg [7:0] mem [15:0];

    always @(posedge wclk or negedge wrst)
        begin
            if(we && !full)
                begin
                    mem[wptr[3:0]]<=data_in;
                end
        end
    
    always @(posedge rclk or negedge rrst)
        begin
            if(!rrst)
                begin
                    data_out<=0;
                end
            else
                begin
                    if(re && !empty)
                        begin
                            data_out<=mem[rptr[3:0]];
                        end
                end
        end


endmodule
