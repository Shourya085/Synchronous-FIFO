`timescale 1ns / 1ps

module sync_fifo_TB;

parameter W_length = 8;
parameter F_length = 8;

reg clk, rst_n;
reg wr_en, rd_en;
reg [W_length-1:0] data_in;
wire [W_length-1:0] data_out;
wire full, empty;

// DUT
Synchronus_FIFO #(W_length, F_length) DUT (
    data_out, full, empty, clk, rst_n, data_in, wr_en, rd_en
);

// Clock
always #5 clk = ~clk;

// ---------------- TEST ----------------
initial begin
    // Initial values
    clk = 0;
    rst_n = 0;
    wr_en = 0;
    rd_en = 0;
    data_in = 0;

    // Apply reset
    #10;
    rst_n = 1;

    // ---------------- WRITE DATA ----------------
    #10;
    wr_en = 1; data_in = 8'hA1; #10;
    wr_en = 1; data_in = 8'hB2; #10;
    wr_en = 1; data_in = 8'hC3; #10;
    wr_en = 1; data_in = 8'hD4; #10;

    wr_en = 0; // stop writing

    // ---------------- READ DATA ----------------
    #10;
    rd_en = 1; #10;
    rd_en = 1; #10;
    rd_en = 1; #10;
    rd_en = 1; #10;

    rd_en = 0;

    // ---------------- END ----------------
    #20;
    $finish;
end

// Monitor (prints everything clearly)
initial begin
    $monitor("Time=%0t | wr_en=%b rd_en=%b | data_in=%h | data_out=%h | full=%b empty=%b",
              $time, wr_en, rd_en, data_in, data_out, full, empty);
end

endmodule