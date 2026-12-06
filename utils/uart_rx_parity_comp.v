module uart_rx_parity_comp(
    input parity_rec,
    input parity_calc,
    input enable,
    output reg parity_isright
);

  assign parity_isright = enable ? (parity_rec == parity_calc) : 1'b0;

endmodule