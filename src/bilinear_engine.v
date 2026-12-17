module bilinear_engine(

    input [7:0] I00,
    input [7:0] I10,
    input [7:0] I01,
    input [7:0] I11,

    input [7:0] a,
    input [7:0] b,

    output reg [7:0] pixel

);

integer top;
integer bottom;

always @(*) begin

    top = ((I00 * (256-a)) +
           (I10 * a)) >> 8;

    bottom = ((I01 * (256-a)) +
              (I11 * a)) >> 8;

    pixel = ((top * (256-b)) +
             (bottom * b)) >> 8;

end

endmodule