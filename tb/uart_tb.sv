`timescale 1ns/1ps

// File: uart_tb.sv
// Author: Diego Dominguez
// Hierarchy: UART verification / SystemVerilog testbench
//
// Description:
// Exercises the integrated UART using a shared interface and clocking
// block. The testbench sends two payloads and records the output waveform.
//
// Clock domains:
//  - clk: generated testbench clock supplied to the DUT and interface
module uart_tb_sv;

  // Use a 1 MHz clock for the integrated UART simulation.
  localparam CLK_PERIOD = 1000; // Clock period in nanoseconds (1 MHz clock)

  logic clk = 0;

  always #(CLK_PERIOD/2) clk = ~clk;

  // Connect the shared testbench interface to the integrated DUT.
  uart_if inc_uart_if (clk); 
  
  uart_top inc_dut (
    .clk(clk),
    .start_tx(inc_uart_if.start_tx),
    .data_in(inc_uart_if.data_in), 
    .done(inc_uart_if.done),
    .data_out(inc_uart_if.data_out),
    .parity_sel(inc_uart_if.parity_sel),
    .parity_isright(inc_uart_if.parity_isright),
    .parity_bit(inc_uart_if.parity_bit)
  );

  

  initial begin
    // Record key receive signals and capture a waveform for inspection.
    $monitor($time, " %b %b %h", inc_uart_if.start_tx, inc_uart_if.done, inc_uart_if.data_out);
    $dumpfile("uart_tb_sv.vcd");
    $dumpvars(0, uart_tb_sv);
    // Send the first payload, then allow time for the frame to complete.
    @(inc_uart_if.cb);
    inc_uart_if.cb.start_tx <= 1'b0;
    inc_uart_if.cb.data_in <= 8'h0;
    
    @(inc_uart_if.cb);
    inc_uart_if.cb.start_tx <= 1'b1;
    inc_uart_if.cb.data_in <= 8'hA5;
    inc_uart_if.cb.parity_sel <= 2'b01; // Set parity to even
    
    @(inc_uart_if.cb);
    inc_uart_if.cb.start_tx <= 1'b0;

    // Send a second payload after the receiver has completed the first.
    repeat (1200) @(inc_uart_if.cb);
    inc_uart_if.cb.data_in <= 8'h2C;

    @(inc_uart_if.cb);

    inc_uart_if.cb.start_tx <= 1'b1;
    inc_uart_if.cb.parity_sel <= 2'b00; // Set parity to none
    
    @(inc_uart_if.cb);
    inc_uart_if.cb.start_tx <= 1'b0;
    repeat (1200) @(inc_uart_if.cb);
    $finish;

  end



endmodule