module top;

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

memory_interface #(

.WIN(WIN),
.HIN(HIN)

) mem(

.x0(x0),
.y0(y0),

.addr00(addr00),
.addr10(addr10),
.addr01(addr01),
.addr11(addr11)

);

bilinear_engine bil(

.I00(I00),
.I10(I10),
.I01(I01),
.I11(I11),
.a(a),
.b(b),

.pixel(pixel)

);


initial
begin

   $readmemh("D:/scale-x/mem/input.hex", image_mem);
$display("image_mem[0] = %d", image_mem[0]);
$display("image_mem[1] = %d", image_mem[1]);
$display("image_mem[2] = %d", image_mem[2]);
$display("image_mem[3] = %d", image_mem[3]);


    scale_x = (WIN << 8) / WOUT;
    scale_y = (HIN << 8) / HOUT;

    for(yout=0; yout<HOUT; yout=yout+1)
    begin
        for(xout=0; xout<WOUT; xout=xout+1)
        begin
           
          #5;
            I00 = image_mem[addr00];
            I10 = image_mem[addr10];
            I01 = image_mem[addr01];
            I11 = image_mem[addr11];

          
          #5;
            output_mem[yout*WOUT+xout] = pixel;

        end
    end
    $writememh("D:/scale-x/mem/output.hex", output_mem);

    $display("Upscaling Complete!");

    $finish;

end

endmodule