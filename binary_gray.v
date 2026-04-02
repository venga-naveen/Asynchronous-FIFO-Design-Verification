module bin_gray(
                bin_in,
                gray_out
                );

    input [4:0] bin_in;
    output [4:0] gray_out;

    assign gray_out = bin_in^(bin_in>>1);


endmodule
