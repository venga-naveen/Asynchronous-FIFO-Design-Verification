module full(
            ws_bwptr,
            ws_brptr,
            full
            //wptr_rst
            );

    input [4:0] ws_bwptr;
    input [4:0] ws_brptr;

    output full;
    //output wptr_rst;

    assign full = (({~ws_bwptr[4],ws_bwptr[3:0]}==ws_brptr) ? 1 : 0); 
    
    //assign full = (wptr_rst==0) ? (({~ws_bwptr[4],ws_bwptr[3:0]}==ws_brptr) ? 1 : 0) : 0;
    //assign full = ((wptr_rst==0) &&  ({~ws_bwptr[4],ws_bwptr[3:0]}==ws_brptr)) ? 1 : 0;

    
    
    //assign wptr_rst = ((ws_brptr[4]==1 && ws_bwptr[4]==1) || (ws_brptr[4]==0 && ws_bwptr[4]==1)) ? 0 : 1;
    //assign wptr_rst = ((ws_brptr[4]==0 && ws_bwptr[4]==1) ) ? 0 : 1;

endmodule
