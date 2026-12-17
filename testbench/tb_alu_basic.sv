
//Basic ALU
`timescale 1ns/1ps

module tb_top_module;
  logic [3:0] a, b;
  logic [2:0] sel;
  logic [3:0]  out;
  logic carry;
  
  

  top_module dut (
    .a(a),
    .b(b),
    .sel(sel),
    .out(out),
    .carry(carry)
  );

  initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0, tb_top_module);

    $display("time |   sel   |   a   | b |  out  | carry ");
    $monitor("%4t | %3b | %4b |   %4b  | %4b | %b",$time, sel, a, b, out,carry);

    sel = 3'b000; a = 4'b1111; b = 4'b0001; #10;
    sel = 3'b001; a = 4'b0110; b = 4'b0010; #10;
    sel = 3'b010; a = 4'b1100; b = 4'b1010; #10;
    sel = 3'b011; a = 4'b1100; b = 4'b1010; #10;
    sel = 3'b100; a = 4'b1100; b = 4'b1010; #10;
    sel = 3'b101; a = 4'b1010; #10;
    sel = 3'b110; a = 4'b0011; #10;
    sel = 3'b111; a = 4'b1100;  #10;
   
    $finish;
  end
endmodule

