// Project     : VLSIT_OPEN_IP_CORE
// Author      : VLSI Technology (VLSIT)
// Module      : m_vlsit_uart_clk_div
// Description : - UART IP - Clock Divider.
//               - Integrates with the SoC architecture (32-bit APB Bus).

import m_vlsit_uart_package::*;
module m_vlsit_uart_clk_div (
  input  logic i_clk,
  input  logic i_rst_n,
  input  logic i_ovs_mode,
  input  logic i_ce,
  output logic o_clk
);
//===========INSTANTIATION========================================================
  logic       iQ;
  logic [7:0] iCounter;
  logic [7:0] counter_threshold;
//==========MAIN PROCESS==========================================================
  // Keep the output at 2x baud: divide 8x input by 4, or 16x input by 8.
  assign counter_threshold = i_ovs_mode ? 8'd4 : 8'd8;

  always_ff @(posedge i_clk or negedge i_rst_n) begin : CD_PROC
    if (!i_rst_n) begin
      iCounter <= '0;
      iQ       <= 1'b0;
    end else begin
      iQ <= 1'b0;

      if (i_ce) begin
        if (iCounter >= (counter_threshold - 8'd1)) begin
          iQ       <= 1'b1;
          iCounter <= '0;
        end else begin
          iCounter <= iCounter + 8'd1;
        end
      end
    end
  end
  assign o_clk = iQ;
endmodule
