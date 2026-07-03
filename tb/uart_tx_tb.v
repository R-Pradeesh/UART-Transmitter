//=========================================================
// Testbench for UART Transmitter
// Description: Applies input data, initiates transmission,
//              monitors serial output, and generates
//              a VCD file for GTKWave simulation.
//=========================================================
`timescale 1ns/1ps

module uart_tx_tb;

reg clk;//generate clock signal
reg reset;// apply reset to the system
reg tx_start;// signal to start transmission
reg [7:0] tx_data;// 8-bit data to be transmitted

wire tx;// output for transmitted data
wire tx_done;// signal indicating transmission completion

uart_tx uut(
    .clk(clk),
    .reset(reset),
    .tx_start(tx_start),
    .tx_data(tx_data),
    .tx(tx),
    .tx_done(tx_done)
);

always #5 clk = ~clk;

initial
begin
    clk = 0;
    reset = 1;
    tx_start = 0;
    tx_data = 8'b10100110;

    #20;
    reset = 0;

    #10;
    tx_start = 1;

    #10;
    tx_start = 0;

    #200;

    $finish;
end

initial
begin
    $dumpfile("uart_tx.vcd");
    $dumpvars(0, uart_tx_tb);
end
endmodule