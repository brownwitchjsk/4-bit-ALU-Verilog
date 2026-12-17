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

  


   
integer s, i, j;  // Stores the value
integer pass_count, fail_count;

  reg [4:0] expected; // Stores the expected ALU output, including an extra bit for carry
reg expected_carry; // Stores the expected carry value

initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0, tb_top_module);

    pass_count = 0;
    fail_count = 0;

    for (s = 0; s < 8; s = s + 1) begin
      for (i = 0; i < 16; i = i + 1) begin // 4 bit = 16 values
            for (j = 0; j < 16; j = j + 1) begin
              
       // Applying inputs to the ALU
                sel = s;
                a = i;
                b = j;

                #1;

                expected = 5'b00000;
                expected_carry = 1'b0;

                case (sel)
                    3'b000: begin
                        expected = a + b;
                        expected_carry = expected[4];
                    end

                    3'b001: expected = a - b;
                    3'b010: expected = a & b;
                    3'b011: expected = a | b;
                    3'b100: expected = a ^ b;
                    3'b101: expected = ~a;
                    3'b110: expected = a << 1;
                    3'b111: expected = a >> 1;
                endcase

                if (out !== expected[3:0] ||
                    carry !== expected_carry) begin

                    fail_count = fail_count + 1;

                    $display("FAIL: sel=%b A=%b B=%b Expected=%b Carry=%b Got=%b Carry=%b",
                        sel, a, b, expected[3:0],
                        expected_carry, out, carry);
                end
                else begin
                    pass_count = pass_count + 1;
                end

            end
        end
    end

    $display("--------------------------------");
    $display("TOTAL TESTS : %0d", pass_count + fail_count);
    $display("PASSED      : %0d", pass_count);
    $display("FAILED      : %0d", fail_count);
    $display("--------------------------------");

    $finish;
end

   
endmodule

