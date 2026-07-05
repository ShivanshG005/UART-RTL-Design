`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 25.06.2026 13:57:10
// Design Name: 
// Module Name: uart_rx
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


module uart_rx(
    input clk,
    input rst,
    input rx,
    input baud_tick,

    output reg [7:0] data_out,
    output reg data_valid,
    output reg parity_error,
    output reg framing_error
);

reg [7:0] shreg;
reg [2:0] cnt;
reg parity_rx;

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
        cnt <= 0;
        shreg <= 0;
        data_out <= 0;
        data_valid <= 0;
        parity_error <= 0;
        framing_error <= 0;
    end
    else
    begin
        data_valid <= 0;

        case(state)

        IDLE:
        begin
            parity_error <= 0;
            framing_error <= 0;

            if(rx == 0)
                state <= START;
        end

        START:
        begin
            if(baud_tick)
            begin
                if(rx == 0)
                begin
                    cnt <= 0;
                    state <= DATA;
                end
                else
                    state <= IDLE;
            end
        end

        DATA:
        begin
            if(baud_tick)
            begin
                shreg[cnt] <= rx;

                if(cnt == 7)
                    state <= PARITY;
                else
                    cnt <= cnt + 1;
            end
        end

        PARITY:
        begin
            if(baud_tick)
            begin
                parity_rx <= rx;

                if(rx != ^shreg)
                    parity_error <= 1;

                state <= STOP;
            end
        end

        STOP:
        begin
            if(baud_tick)
            begin
                if(rx != 1'b1)
                    framing_error <= 1;

                data_out <= shreg;
                data_valid <= 1;
                state <= IDLE;
            end
        end

        default:
            state <= IDLE;

        endcase
    end
end

endmodule
