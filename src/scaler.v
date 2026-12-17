module scaler;

parameter WIN  = 1280;
parameter HIN  = 720;

parameter WOUT = 1920;
parameter HOUT = 1080;

// Input Image Memory
reg [7:0] image_mem [0:WIN*HIN-1];

// Output Image Memory
reg [7:0] output_mem [0:WOUT*HOUT-1];

// Variables
integer scale_x, scale_y;

integer x_fixed, y_fixed;

integer x0 , y0;

integer a, b;

integer addr00, addr10, addr01, addr11;   // We'll use these in the next step

integer top, bottom;                      // We'll use these later

integer pixel;                            // Final interpolated pixel (later)
integer xout, yout;
integer x1 , y1;
initial
begin

    // Load input image
    $readmemh("mem/input.hex", image_mem);
     scale_x = (WIN << 8) / WOUT;
     scale_y = (HIN << 8) / HOUT;
    // Generate every output pixel
    for(yout = 0; yout < HOUT; yout = yout + 1)
    begin

        for(xout = 0; xout < WOUT; xout = xout + 1)
        begin

         

         x_fixed = xout * scale_x;
         y_fixed = yout * scale_y;

        x0 = x_fixed >> 8;
        y0 = y_fixed >> 8;

        a = x_fixed & 8'hFF;
        b = y_fixed & 8'hFF;
            // Boundary Handling

        if (x0 >= WIN - 1)
        x1 = WIN - 1;
        else
        x1 = x0 + 1;

        if (y0 >= HIN - 1)
        y1 = HIN - 1;
        else
         y1 = y0 + 1;

        addr00 = y0 * WIN + x0;
        addr10 = y0 * WIN + x1;
        addr01 = y1 * WIN + x0;
        addr11 = y1 * WIN + x1;

        top    = ((image_mem[addr00] * (256 - a)) + (image_mem[addr10] * a)) >> 8;
        bottom = ((image_mem[addr01] * (256 - a)) + (image_mem[addr11] * a)) >> 8;

        pixel  = ((top * (256 - b)) + (bottom * b)) >> 8;

        output_mem[yout * WOUT + xout] = pixel;
        end

    end

    // Save output image
    $writememh("mem/output.hex", output_mem);

    $display("Upscaling Complete!");

    $finish;

end

endmodule