module uart_rx_reg_parity(
    input clk,
    input en,
    input shift_data_in,
    output reg parity_bit
);

  always @(posedge clk) begin
    if (en) begin
      parity_bit <= shift_data_in;
    end
  end

endmodule