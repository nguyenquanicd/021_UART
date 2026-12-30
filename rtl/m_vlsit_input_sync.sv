// Project     : VLSIT_OPEN_IP_CORE
// Author      : VLSI Technology (VLSIT)
// Module      : m_vlsit_input_sync
// Description : - UART IP - Input Synchronizer.
//               - Integrates with the SoC architecture (32-bit APB Bus).

import m_vlsit_uart_package::*;
module m_vlsit_input_sync #(
  parameter logic RST_INPUT_SYNC = 1'b0
)(
  input  logic i_clk,
  input  logic i_rst_n,
  input  logic i_d,
  output logic o_q
);
//===================DECLARATION=================================
  logic [1:0] iD;
//================Input Synchronous==============================
  always_ff @(posedge i_clk or negedge i_rst_n) begin : IS_D
    if (!i_rst_n) begin
      iD <= {2{RST_INPUT_SYNC}};
    end else begin
      iD[0] <= i_d;
      iD[1] <= iD[0];
    end
  end
  assign o_q = iD[1];
endmodule