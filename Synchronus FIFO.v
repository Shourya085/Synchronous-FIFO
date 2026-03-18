`timescale 1ns / 1ps

module Synchronus_FIFO(
    data_out, full, empty, clk, rst_n, data_in, wr_en, rd_en
);

parameter W_length = 8;
parameter F_length = 8;

input clk, rst_n, wr_en, rd_en;
input  [W_length-1:0] data_in;
output reg [W_length-1:0] data_out;
output full, empty;

// Memory
reg [W_length-1:0] fifo [F_length-1:0];

// Pointers
reg [$clog2(F_length)-1:0] w_ptr, r_ptr;
reg [$clog2(F_length):0] count;

// Reset
always @(posedge clk or negedge rst_n) begin
if (!rst_n) begin
w_ptr <= 0;
r_ptr <= 0;
count <= 0;
data_out <= 0;
end else begin

// WRITE
if (wr_en && !full) begin
fifo[w_ptr] <= data_in;
w_ptr <= w_ptr + 1;
count <= count + 1;
end

// READ
if (rd_en && !empty) begin
data_out <= fifo[r_ptr];
r_ptr <= r_ptr + 1;
count <= count - 1;
end
 end
end

// Status signals
assign full  = (count == F_length);
assign empty = (count == 0);

endmodule