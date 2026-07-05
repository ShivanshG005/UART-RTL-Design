`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 25.06.2026 14:23:40
// Design Name: 
// Module Name: uart_tb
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


module uart_tb;

logic clk;
logic rst;

logic baud_tick;

logic [7:0] data_in;
logic tx_start;

logic tx;
logic tx_done;

logic [7:0] data_out;
logic data_valid;

logic parity_error;
logic framing_error;


// Clock Generation
always #10 clk = ~clk;


// Baud Generator
baud_gen bg (
    .clk(clk),
    .rst(rst),
    .baud_tick(baud_tick)
);


// UART TX
uart_tx tx_uut (
    .clk(clk),
    .rst(rst),
    .baud_tick(baud_tick),

    .data_in(data_in),
    .tx_start(tx_start),

    .tx(tx),
    .tx_done(tx_done)
);


// UART RX
uart_rx rx_uut (
    .clk(clk),
    .rst(rst),
    .rx(tx),

    .baud_tick(baud_tick),

    .data_out(data_out),
    .data_valid(data_valid),

    .parity_error(parity_error),
    .framing_error(framing_error)
);


// Test
initial
begin

    clk = 0;
    rst = 1;
    tx_start = 0;
    data_in = 0;

    // Reset
    #100;
    rst = 0;

    // Test 1
    send_data(8'hA5);

    // Test 2
    send_data(8'h55);

    // Test 3
    send_data(8'hF0);

    #5000;
    $finish;

end


// Task
task send_data(input [7:0] d);

begin

    @(posedge clk);

    data_in = d;
    tx_start = 1;

    @(posedge clk);

    tx_start = 0;

    wait(data_valid);

    $display("--------------------------------");
    $display("TX Data      = %h", d);
    $display("RX Data      = %h", data_out);
    $display("Parity Error = %0d", parity_error);
    $display("Framing Error= %0d", framing_error);

    if(data_out == d)
        $display("PASS");
    else
        $display("FAIL");

    $display("--------------------------------");

end

endtask

endmodule
