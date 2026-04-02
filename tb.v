module tb(wclk,rclk,wrst,rrst,
          data_in,data_out,we,re
          );

   output reg  wclk,rclk;
    output reg  wrst,rrst;
  output reg we,re;
 output reg [7:0]data_in; 
  input [7:0]data_out;

 initial wclk=0;
   always#5 wclk=~wclk;
 
 initial rclk=0;
always #10 rclk=~rclk;
 

 initial begin
    wrst=0;
#50 wrst =1;
 end
initial begin
 rrst=0;
 #50 rrst=1;
 end

initial begin 
wait(wrst==1);
@(posedge wclk);
write(1);
@(posedge wclk);
write(0);
@(posedge wclk);

end

initial begin
wait(rrst==1);
@(posedge rclk);
read(1);
@(posedge rclk);
end

task write(input x);
begin
     we=x;
    if(we==1)
          data_in=$urandom;
    else 
        data_in=0;
end
endtask

task read(input x);

   re=x;
endtask










/*
 task w1();
 begin
 we=0;re=0;
 wait(wrst==1);
 @(posedge wclk);
 we=1;re=0;
 data_in=$random;
 @(posedge wclk);
 re=0;
 end
 endtask

 task r1();
 begin
we=0;
re=0;
data_in=0;
wait(rrst==1);
@(posedge rclk);
we=0;re=1;
data_in=$random;
@(posedge rclk);
we=0;
 end
endtask
*/
/* 
 initial begin
  we=0;
  re=0;
  data_in=0;
  wait(wrst==1)
  repeat(16)begin
  @(posedge wclk);
  we=1;re=0;
  data_in=$random;
  @(posedge wclk);
  we=0;
  end
   end
   */
   /*
 initial begin
   we=0;re=0;
   data_in=0;
   wait(rrst==1)
   repeat(16)begin
   @(posedge rclk);
   we=0;re=1;
   data_in=$random;
   @(posedge rclk);
   we=0;
    end
 end*/
  initial begin
#500 $finish;


end


endmodule
