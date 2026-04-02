`include"design_top.v"
`include"tb.v"

module top;
wire wclk,rclk,wrst,rrst;
wire we ,re;
wire [7:0]data_in;
wire [7:0]data_out;
wire full,empty;



design_top  t1(
              .wclk(wclk),
              .rclk(rclk),
              .wrst(wrst),
              .rrst(rrst),
              .we(we),
              .re(re),
              .data_in(data_in),
              .data_out(data_out),
              .full(full),
              .empty(empty)
               );
        tb t2(
              .wclk(wclk),
              .rclk(rclk),
              .wrst(wrst),
              .rrst(rrst),
              .data_in(data_in),
              .data_out(data_out),
              .we(we),
              .re(re)
              );





endmodule
