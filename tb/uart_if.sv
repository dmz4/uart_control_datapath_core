`timescale 1ns/1ps

// File: uart_if.sv
// Author: Diego Dominguez
// Hierarchy: UART testbench / shared interface
//
// Description:
// Groups the testbench signals used to drive and observe the integrated
// UART. Its clocking block coordinates testbench activity with clk.
//
// Clock domains:
//  - clk: testbench synchronization reference
interface uart_if (input logic clk);
  // Testbench inputs and DUT outputs shared through the interface.
  logic start_tx;
  logic [7:0] data_in;
  logic [1:0] parity_sel;
  logic done;
  logic [7:0] data_out;
  logic parity_isright;
  logic parity_bit;

  // Drive inputs and sample outputs relative to the active clock edge.
  clocking cb @(posedge clk);
    default input #1step output #1ns;
    input done, data_out, parity_isright, parity_bit;
    output start_tx, data_in, parity_sel;
  endclocking

  // Restrict testbench access to the clocking block.
  modport TB (clocking cb);

endinterface