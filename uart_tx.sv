`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 25.06.2026 13:56:10
// Design Name: 
// Module Name: uart_tx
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


module uart_tx(
    input clk,
    input rst,
    input baud_tick,

    input [7:0] data_in,
    input tx_start,

    output reg tx,
    output reg tx_done
);

reg [7:0] shreg;
reg [2:0] cnt;
reg parity_bit;

reg [2:0] state;

parameter IDLE   = 3'd0,
          START  = 3'd1,
          DATA   = 3'd2,
          PARITY = 3'd3,
          STOP   = 3'd4;

always @(posedge clk or posedge rst)
begin
    if(rst)
    begin
        state <= IDLE;
        tx <= 1'b1;
        tx_done <= 0;
        cnt <= 0;
    end
    else
    begin
        tx_done <= 0;

        case(state)

        IDLE:
        begin
            tx <= 1'b1;

            if(tx_start)
            begin
                shreg <= data_in;
                parity_bit <= ^data_in;
                cnt <= 0;
                state <= START;
            end
        end

        START:
        begin
            tx <= 1'b0;

            if(baud_tick)
                state <= DATA;
        end

        DATA:
        begin
            tx <= shreg[cnt];

            if(baud_tick)
            begin
                if(cnt == 7)
                    state <= PARITY;
                else
                    cnt <= cnt + 1;
            end
        end

        PARITY:
        begin
            tx <= parity_bit;

            if(baud_tick)
                state <= STOP;
        end

        STOP:
        begin
            tx <= 1'b1;

            if(baud_tick)
            begin
                tx_done <= 1;
                state <= IDLE;
            end
        end

        default:
            state <= IDLE;

        endcase
    end
end

endmodule