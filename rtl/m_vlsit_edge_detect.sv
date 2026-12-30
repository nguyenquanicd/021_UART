// Project     : VLSIT_OPEN_IP_CORE
// Author      : VLSI Technology (VLSIT)
// Module      : m_vlsit_edge_detect
// Description : - UART IP - Edge Detector.
//               - Integrates with the SoC architecture (32-bit APB Bus).

import m_vlsit_uart_package::*;
module m_vlsit_edge_detect #(
  parameter logic RST_EDGE_DETECT = 1'b0
)(
  input  logic i_clk,
  input  logic i_rst_n,
  input  logic i_signal,
  output logic o_rising_edge,
  output logic o_falling_edge
);
//=====================DECLARATION============================================
  logic iDd;
//=====================Store D================================================
  always_ff @(posedge i_clk or negedge i_rst_n) begin: ED_D
    if(!i_rst_n) begin
      iDd <= RST_EDGE_DETECT;
    end else begin
      iDd <= i_signal;
    end
  end
  assign o_rising_edge  = ~iDd &  i_signal;
  assign o_falling_edge =  iDd & ~i_signal;
endmodule