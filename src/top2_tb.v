`timescale 1ns/1ps

module top2_tb;

reg clk;
reg reset;

// Instantiate DUT
top2 uut (

    .clk(clk),
    .reset(reset)

);

// Clock generation
initial
begin
    clk = 0;
    forever #5 clk = ~clk;
end

// Test
initial
begin

    reset = 1;

    // Initialize scale factors
    uut.scale_x = (uut.WIN << 8) / uut.WOUT;
    uut.scale_y = (uut.HIN << 8) / uut.HOUT;

    // Load image
    $readmemh("D:/scale-x/mem/input.hex", uut.image_mem);

    #20;
    reset = 0;

    // Wait until controller finishes
    wait(uut.done);

    // Flush pipeline
    repeat(4)
        @(posedge clk);

    // Save output image
    $writememh("D:/scale-x/mem/output.hex", uut.output_mem);

    $display("Upscaling Complete!");

    $finish;

end

endmodule