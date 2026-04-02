module empty(
             rs_brptr,
             rs_bwptr,
             empty
             //rptr_rst
             );

    input [4:0] rs_brptr;
    input [4:0] rs_bwptr;

    output empty;
    //output rptr_rst;

    assign empty = (rs_brptr==rs_bwptr) ? 1 : 0;

    //assign empty = (rptr_rst==1) ? ((rs_brptr==rs_bwptr) ? 1 : 0) : 0; 
    //assign empty = ((rptr_rst==1) && (rs_brptr==rs_bwptr)) ? 1 : 0; 

    //assign rptr_rst = (rs_brptr[4]==1) ? 0 : 1;
    //assign rptr_rst = (rs_brptr[4]==1 && rs_bwptr[4]==0) ? 0 : 1;


endmodule
