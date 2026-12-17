module controller #(

    parameter WOUT = 1920,
    parameter HOUT = 1080

)(

    input clk,
    input reset,

    output reg [31:0] xout,
    output reg [31:0] yout,

    output reg done

);

always @(posedge clk)
begin

    if(reset)
    begin
        xout <= 0;
        yout <= 0;
        done <= 0;
    end

    else if(!done)
    begin

        if(xout == WOUT-1)
        begin

            xout <= 0;

            if(yout == HOUT-1)
            begin
                done <= 1;
            end
            else
            begin
                yout <= yout + 1;
            end

        end

        else
        begin
            xout <= xout + 1;
        end

    end

end

endmodule