module alu #(parameter WIDTH = 8) (
    input wire [WIDTH-1:0] in_a, in_b,
    input wire [2:0] opcode,
    output reg [WIDTH-1:0] alu_out,
    output wire a_is_zero
);

// a_is_0 is 1 when in_a equals zero
assign a_is_zero = !in_a ? 1'b1 : 1'b0;

always @* 
begin      
    if (opcode === 3'b010)
        alu_out = in_a + in_b;
    else if (opcode === 3'b011)
        alu_out = in_a & in_b;
    else if (opcode === 3'b100)
        alu_out = in_a ^ in_b;
    else if (opcode === 3'b101)
        alu_out = in_b;
    else
        alu_out = in_a; // PASS A
    
end

endmodule