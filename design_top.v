`include "counter.v"
`include "binary_gray.v"
`include "gray_bin.v"
`include "d_ff.v"
`include "fifo.v"
`include"full.v"
`include"empty.v"

module design_top(
                  wclk,rclk,
                  wrst,rrst,
                  we,re,data_in,
                  data_out,
                  full,empty
                  );
    input wclk;
    input rclk;
    input wrst;
    input rrst;

    input we;
    input re;
    input [7:0] data_in;
    output [7:0] data_out;
    output full;
    output empty;

    // wclk_domain
    wire [4:0] ws_bwptr;
    wire [4:0] ws_gwptr;
    wire [4:0] ws_grptr_temp;
    wire [4:0] ws_grptr;
    wire [4:0] ws_brptr;
   // wire        wptr_rst;

    // rclk_domain
    wire [4:0] rs_gwptr_temp;
    wire [4:0] rs_gwptr;
    wire [4:0] rs_bwptr;
    wire [4:0] rs_brptr;
    wire [4:0] rs_grptr;
    //wire        rptr_rst;

    //wire full;
    //wire empty;

    counter wc1 (
                 .clk(wclk),
                 .rst(wrst),
                 .en(we),
                 //.ptr_rst(wptr_rst),
                 .counter_op(ws_bwptr),
                 .full(full)
                 );

    bin_gray wbg(
                 .bin_in(ws_bwptr),
                 .gray_out(ws_gwptr)
                 );

    d_ff    r_syc (
                   .clk(rclk),
                   .rst(rrst),
                   .d(ws_gwptr),
                   .q(rs_gwptr_temp)
                   );

    d_ff    r_syc1 (
                   .clk(rclk),
                   .rst(rrst),
                   .d(rs_gwptr_temp),
                   .q(rs_gwptr)
                   );

    gray_bin rgb (
                  .gray_in(rs_gwptr),
                  .bin_out(rs_bwptr)
                  );

    counter rc1 (
                 .clk(rclk),
                 .rst(rrst),
                 .en(re),
                 //.ptr_rst(rptr_rst),
                 .counter_op(rs_brptr),
                 .full(full)
                 
                 );

    bin_gray rbg (
                  .bin_in(rs_brptr),
                  .gray_out(rs_grptr)
                  );

    d_ff    w_sync (
                    .clk(wclk),
                    .rst(wrst),
                    .d(rs_grptr),
                    .q(ws_grptr_temp)
                    );

    d_ff    w_sync1 (
                    .clk(wclk),
                    .rst(wrst),
                    .d(ws_grptr_temp),
                    .q(ws_grptr)
                    );

    gray_bin wgb (
                  .gray_in(ws_grptr),
                  .bin_out(ws_brptr)
                  );

    full        f1 (
                    .ws_bwptr(ws_bwptr),
                    .ws_brptr(ws_brptr),
                    .full(full)
                    //.wptr_rst(wptr_rst)
                    );

    empty       e1 (
                    .rs_brptr(rs_brptr),
                    .rs_bwptr(rs_bwptr),
                    .empty(empty)
                    //.rptr_rst(rptr_rst)
                    );

    fifo fifo_dut (
                   .wclk(wclk),
                   .wrst(wrst),
                   .rclk(rclk),
                   .rrst(rrst),
                   .we(we),
                   .re(re),
                   .wptr(ws_bwptr),
                   .rptr(rs_brptr),
                   .full(full),
                   .empty(empty),
                   .data_in(data_in),
                   .data_out(data_out)
                   );

endmodule
