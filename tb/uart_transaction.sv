class transaction;
  randc bit [7:0] data;
  randc bit [1:0] parity_sel; // 00: No parity, 01: Even parity, 10: Odd parity
  rand bit inject_parity_error; // 0: No error, 1: Inject parity error

  constraint parity_sel_c {
    parity_sel inside {2'b00, 2'b01, 2'b10}; // Restrict to valid parity selection values
  }

  constraint inject_parity_error_c {
    if (parity_sel == 2'b00) {
      inject_parity_error == 0; // No parity error injection for no parity
    }
    else {
      inject_parity_error dist {0 := 55, 1 := 45}; // Allow error injection for even or odd parity
    }
  }
  
endclass