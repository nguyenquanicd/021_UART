// Project     : VLSIT_OPEN_IP_CORE
// Author      : VLSI Technology (VLSIT)
// Module      : m_vlsit_uart_baudgen
// Description : - UART IP - BaudRate Generator.
//               - Integrates with the SoC architecture (32-bit APB Bus).

import m_vlsit_uart_package::*;
module m_vlsit_uart_baudgen (
  input  logic        i_clk,
  input  logic        i_rst_n,
  input  logic        i_ce,
  input  logic        i_clear,
  input  logic [15:0] i_divider,
  output logic        o_baudtick
);
//==============DECLARATION===============================================================
  logic [15:0] iCounter; 
//==============BAUDRATE COUNTER==========================================================
  always_ff @(posedge i_clk or negedge i_rst_n) begin : BG_COUNT
    if (!i_rst_n) begin
      iCounter   <= '0;
      o_baudtick <= 1'b0;
    end else begin
      if (i_clear) begin
        iCounter   <= '0;
        o_baudtick <= 1'b0;
      end else if (i_ce) begin
        if (i_divider == 16'd1) begin
           iCounter   <= '0;
           o_baudtick <= 1'b1;        
        end else if (iCounter >= i_divider - 16'd1) begin
           iCounter   <= '0;
           o_baudtick <= 1'b1;
        end else begin
           iCounter   <= iCounter + 1'b1;
           o_baudtick <= 1'b0;
        end
      end else begin
        o_baudtick <= 1'b0; 
      end
    end
  end
endmodule