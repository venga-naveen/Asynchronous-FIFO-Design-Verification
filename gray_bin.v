module gray_bin(
                gray_in,
                bin_out
                );
    input [4:0] gray_in;
    //wire [4:0] gray;
    output  [4:0] bin_out;

    //assign gray = gray_in^(gray_in>>1);
    //assign bin_out = gray^(gray>>2);
   
   

    assign bin_out = {gray_in[4],
                      bin_out[4]^gray_in[3],
                      bin_out[3]^gray_in[2],
                      bin_out[2]^gray_in[1],
                      bin_out[1]^gray_in[0]
                      };



endmodule


