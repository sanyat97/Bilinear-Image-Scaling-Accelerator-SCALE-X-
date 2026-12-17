module memory_interface #(

    parameter WIN = 1280,
    parameter HIN = 720

)(
    input  [31:0] x0,
    input  [31:0] y0,

    output reg [31:0] addr00,
    output reg [31:0] addr10,
    output reg [31:0] addr01,
    output reg [31:0] addr11

);

reg [31:0] x1;
reg [31:0] y1;

always @(*) begin

    if (x0 >= WIN-1)
        x1 = WIN-1;
    else
        x1 = x0 + 1;

    if (y0 >= HIN-1)
        y1 = HIN-1;
    else
        y1 = y0 + 1;

    addr00 = y0 * WIN + x0;
    addr10 = y0 * WIN + x1;
    addr01 = y1 * WIN + x0;
    addr11 = y1 * WIN + x1;

end

endmodule