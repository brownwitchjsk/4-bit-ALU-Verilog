module top_module( 
  input [3:0] a,
  input [3:0] b,
  input [2:0] sel,
  output reg[3:0] out,
  output reg carry
);
  reg [4:0] temp;
  
  always @(*) begin
    out = 4'b0000;
    carry = 1'b0;

    case (sel)

        3'b000: begin
            temp = a + b;
            out = temp[3:0];
            carry = temp[4];
        end

        3'b001: out = a - b;
        3'b010: out = a & b;
        3'b011: out = a | b;
        3'b100: out = a ^ b;
        3'b101: out = ~a;
        3'b110: out = a << 1;
        3'b111: out = a >> 1;

    endcase
end
endmodule

