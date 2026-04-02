module counter(
               clk,rst,
               en,
               //ptr_rst,
               counter_op,
               full 
               );

    input clk;
    input rst;
    input en;
    //input ptr_rst;
    output reg [4:0] counter_op;
    input full;
    

    always @(posedge clk or negedge rst)
        begin
            if(!rst)
                begin
                    counter_op<=0;
                end
            else
                begin
                //if(ptr_rst)
                  //  begin
                    if(en==1&&!full)
                        begin
                            counter_op<=counter_op+1;
                        end
                    if(en==0&&full)
                        begin
                            counter_op<=counter_op;
                        end
                    //end
                //else
                  //  begin
                        //counter_op<=0;
                  //  end
                end
        end

endmodule
