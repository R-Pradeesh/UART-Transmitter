//=========================================================
// Project    : UART Transmitter
// Author     : Rayi Pradeesh
// Language   : Verilog HDL
// Description: Implements a UART transmitter for serial
//              communication. Transmits 8-bit data with
//              start and stop bits.
//=========================================================
module uart_tx(
    input clk,//generate clock signal
    input reset,// apply reset to the system
    input tx_start,// signal to start transmission
    input [7:0] tx_data,// 8-bit data to be transmitted
    output reg tx,// output for transmitted data
    output reg tx_done// signal indicating transmission completion
);

reg [1:0] state;// current state of the UART transmitter
reg [2:0] bit_count;// counter for the number of bits transmitted
reg [7:0] shift_reg;// shift register to hold the data being transmitted
parameter IDLE  = 2'b00,
          START = 2'b01,
          DATA  = 2'b10,
          STOP  = 2'b11;
// State transition logic
always @(posedge clk or posedge reset)
begin
    if(reset)
    begin
        state <= IDLE;
        tx <= 1'b1;
        tx_done <= 1'b0;
        bit_count <= 3'd0;
        shift_reg <= 8'd0;
    end
    else
    begin
        case(state)
        
            IDLE:
            begin
                tx <= 1'b1;
                tx_done <= 1'b0;
            // Check if transmission should start
                if(tx_start)
                begin
                    shift_reg <= tx_data;
                    bit_count <= 3'd0;
                    state <= START;
                end
            end

            START:
            begin
                tx <= 1'b0;
                state <= DATA;
            end

            DATA:
            begin
                tx <= shift_reg[0];
                shift_reg <= shift_reg >> 1;

                if(bit_count == 3'd7)
                    state <= STOP;
                else
                    bit_count <= bit_count + 1;
            end

            STOP:
            begin
                tx <= 1'b1;
                tx_done <= 1'b1;
                state <= IDLE;
            end

        endcase
    end
end

endmodule