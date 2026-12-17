module coordinate_generator(

    input [31:0] xout,
    input [31:0] yout,

    input [31:0] scale_x,
    input [31:0] scale_y,

    output reg [31:0] x0,
    output reg [31:0] y0,

    output reg [7:0] a,
    output reg [7:0] b

);

integer x_fixed;
integer y_fixed;

always @(*) begin
    x_fixed = xout * scale_x;
    y_fixed = yout * scale_y;

    x0 = x_fixed >> 8;
    y0 = y_fixed >> 8;

    a = x_fixed & 8'hFF;
    b = y_fixed & 8'hFF;
end

endmodule