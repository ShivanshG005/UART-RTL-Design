`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 25.06.2026 13:54:37
// Design Name: 
// Module Name: baud_gen
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module baud_gen
#(
    parameter DIV = 434
)
(
    input clk,
    input rst,
    output reg baud_tick
);

reg [15:0] cnt;

always @(posedge clk or posedge rst)
begin
    if(rst)
    begin
        cnt <= 0;
        baud_tick <= 0;
    end
    else
    begin
        if(cnt == DIV-1)
        begin
            cnt <= 0;
            baud_tick <= 1;
        end
        else
        begin
            cnt <= cnt + 1;
            baud_tick <= 0;
        end
    end
end

endmodule
