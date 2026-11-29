/*
 * Copyright (c) 2026 Gergo Erdi
 * SPDX-License-Identifier: Apache-2.0
 */

`default_nettype none

module tt_um_gergoerdi_flappysquare(
  input  wire [7:0] ui_in,    // Dedicated inputs
  output wire [7:0] uo_out,   // Dedicated outputs
  input  wire [7:0] uio_in,   // IOs: Input path
  output wire [7:0] uio_out,  // IOs: Output path
  output wire [7:0] uio_oe,   // IOs: Enable path (active high: 0=input, 1=output)
  input  wire       ena,      // always 1 when the design is powered, so you can ignore it
  input  wire       clk,      // clock
  input  wire       rst_n     // reset_n - low to reset
);

  // VGA signals
  wire hsync;
  wire vsync;
  wire [1:0] R;
  wire [1:0] G;
  wire [1:0] B;
  wire video_active;

  // TinyVGA PMOD
  assign uo_out = {hsync, B[0], G[0], R[0], vsync, B[1], G[1], R[1]};

  // Unused outputs assigned to 0.
  assign uio_out = 0;
  assign uio_oe  = 0;

  // Suppress unused signals warning
  wire _unused_ok = &{ena, ui_in, uio_in};

  wire [7:0] vgar;
  wire [7:0] vgag;
  wire [7:0] vgab;

  topEntity u_topEntity(
                        .CLK_25MHZ(clk),
                        .RESET(~rst_n),
                        .BTN(ui_in[0]),
                        .VGA_HSYNC(hsync),
                        .VGA_VSYNC(vsync),
                        .VGA_DE(video_active),
                        .VGA_RED(vgar),
                        .VGA_GREEN(vgag),
                        .VGA_BLUE(vgab));

  assign R = video_active ? vgar[7:6] : 2'b00;
  assign G = video_active ? vgag[7:6] : 2'b00;
  assign B = video_active ? vgab[7:6] : 2'b00;
  
endmodule
