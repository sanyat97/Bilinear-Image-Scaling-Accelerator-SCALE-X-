module top2(

    input clk,
    input reset

);
parameter WIN  = 1280;
parameter HIN  = 720;

parameter WOUT = 1920;
parameter HOUT = 1080;

// Memories
reg [7:0] image_mem [0:WIN*HIN-1];
reg [7:0] output_mem [0:WOUT*HOUT-1];

// Loop Variables
reg [31:0] xout;
reg [31:0] yout;

// Scale
reg [31:0] scale_x;
reg [31:0] scale_y;

// Wires between modules
wire [31:0] x0;
wire [31:0] y0;
wire [7:0] a, b;

wire [31:0] addr00, addr10, addr01, addr11;
reg [7:0] I00;
reg [7:0] I10;
reg [7:0] I01;
reg [7:0] I11;
wire [7:0] pixel;
// Pipeline registers(corrdinate_generator -> memory_interface)
reg [31:0] cor_mem_x0;
reg [31:0] cor_mem_y0;

reg [7:0]  cor_mem_a;
reg [7:0]  cor_mem_b;

reg [31:0] cor_mem_xout;
reg [31:0] cor_mem_yout;
// Pipeline registers(memory_interface -> bilinear_engine)
reg [7:0] mem_bil_I00;
reg [7:0] mem_bil_I10;
reg [7:0] mem_bil_I01;
reg [7:0] mem_bil_I11;

reg [7:0] mem_bil_a;
reg [7:0] mem_bil_b;

reg [31:0] mem_bil_xout;
reg [31:0] mem_bil_yout;
// Pipeline registers(bilinear_engine -> output)
reg [7:0] bil_out_pixel;
reg [31:0] bil_out_xout;
reg [31:0] bil_out_yout;
wire done;
controller ctrl(

    .clk(clk),
    .reset(reset),

    .xout(xout),
    .yout(yout),

    .done(done)

);
coordinate_generator cg(

    .xout(xout),
    .yout(yout),

    .scale_x(scale_x),
    .scale_y(scale_y),

    .x0(x0),
    .y0(y0),

    .a(a),
    .b(b)

);
always @(posedge clk)
begin
    cor_mem_x0   <= x0;
    cor_mem_y0   <= y0;

    cor_mem_a    <= a;
    cor_mem_b    <= b;

    cor_mem_xout <= xout;
    cor_mem_yout <= yout;
end
memory_interface #(

.WIN(WIN),
.HIN(HIN)

) mem(

.x0(cor_mem_x0),
.y0(cor_mem_y0),

.addr00(addr00),
.addr10(addr10),
.addr01(addr01),
.addr11(addr11)

);
// Memory → Bilinear pipeline registers


always @(posedge clk)
begin
    mem_bil_I00  <= image_mem[addr00];
    mem_bil_I10  <= image_mem[addr10];
    mem_bil_I01  <= image_mem[addr01];
    mem_bil_I11  <= image_mem[addr11];

    mem_bil_a    <= cor_mem_a;
    mem_bil_b    <= cor_mem_b;

    mem_bil_xout <= cor_mem_xout;
    mem_bil_yout <= cor_mem_yout;
end
bilinear_engine bil(

.I00( mem_bil_I00),
.I10( mem_bil_I10 ),
.I01( mem_bil_I01 ),
.I11( mem_bil_I11 ),
.a( mem_bil_a ),
.b( mem_bil_b ),

.pixel(pixel)

);
// Bilinear -> Output registers

always @(posedge clk)
begin

    bil_out_pixel <= pixel;

    bil_out_xout <= mem_bil_xout;
    bil_out_yout <= mem_bil_yout;

end
always @(posedge clk)
begin

    output_mem[bil_out_yout * WOUT + bil_out_xout] <= bil_out_pixel;

end
endmodule
