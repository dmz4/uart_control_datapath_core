// File: uart_top.v
// Author: Diego Dominguez
// Hierarchy: Integrated UART top-level module
//
// Description:
// Connects the transmitter output to the receiver input to form an
// integrated UART loopback. The module exposes the transmit request and
// payload, along with the received payload, parity bit, and done signal.
//
// Clock domains:
//  - clk: shared system clock for the transmitter and receiver
module uart_top (
  input clk, 
  input start_tx,
  input [1:0] parity_sel,
  input [7:0] data_in, 
  output done,
  output [7:0] data_out,
  output parity_isright,
  output parity_bit

); 

  wire wire_data;

  // Route the transmitted serial stream directly into the receiver.
  uart_tx_top uart_tx (
    .clk(clk),
    .data_in(data_in),
    .start_tx(start_tx),
    .tx_serial(wire_data),
    .parity_sel(parity_sel)
  );

  uart_rx_top uart_rx(
    .clk(clk),
    .data_in(wire_data),
    .data_out(data_out),
    .parity_sel(parity_sel),
    .done(done),
    .parity_isright(parity_isright),
    .parity_bit(parity_bit)
  );




endmodule