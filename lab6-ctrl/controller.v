module controller(
    input zero,
    input [2:0] phase, opcode,
    output reg sel, rd, ld_ir, halt, inc_pc, ld_ac, ld_pc, wr, data_e
);

// Intermediate values
reg ALU_OP;
reg HALT;
reg SKZ;
reg JMP;
reg STO;

always @*
begin
    // Get value for ALU_OP
    if (opcode == 3'b010 || opcode == 3'b011 || opcode == 3'b100 || opcode == 3'b101)
        ALU_OP = 1;
    else ALU_OP = 0;

    // Get value for HALT
    HALT = opcode == 3'b000 ? 1 : 0;

    // Get value for SKZ
    SKZ = opcode == 3'b001 ? 1 : 0;

    // Get value for JMP
    JMP = opcode == 3'b111 ? 1 : 0;

    // Get value for STO
    STO = opcode == 3'b110 ? 1 : 0;

    if (phase == 0) begin
        sel = 1;
        rd = 0;
        ld_ir = 0;
        halt = 0;
        inc_pc = 0;
        ld_ac = 0;
        ld_pc = 0;
        wr = 0;
        data_e = 0;
    end
    else if (phase == 1) begin
        sel = 1;
        rd = 1;
        ld_ir = 0;
        halt = 0;
        inc_pc = 0;
        ld_ac = 0;
        ld_pc = 0;
        wr = 0;
        data_e = 0;
    end
    else if (phase == 2) begin
        sel = 1;
        rd = 1;
        ld_ir = 1;
        halt = 0;
        inc_pc = 0;
        ld_ac = 0;
        ld_pc = 0;
        wr = 0;
        data_e = 0;
    end
    else if (phase == 3) begin
        sel = 1;
        rd = 1;
        ld_ir = 1;
        halt = 0;
        inc_pc = 0;
        ld_ac = 0;
        ld_pc = 0;
        wr = 0;
        data_e = 0;
    end
    else if (phase == 4) begin
        sel = 0;
        rd = 0;
        ld_ir = 0;
        halt = HALT;
        inc_pc = 1;
        ld_ac = 0;
        ld_pc = 0;
        wr = 0;
        data_e = 0;
    end
    else if (phase == 5) begin
        sel = 0;
        rd = ALU_OP;
        ld_ir = 0;
        halt = 0;
        inc_pc = 0;
        ld_ac = 0;
        ld_pc = 0;
        wr = 0;
        data_e = 0;
    end

    else if (phase == 6) begin
        sel = 0;
        rd = ALU_OP;
        ld_ir = 0;
        halt = 0;
        inc_pc = SKZ && zero;
        ld_ac = 0;
        ld_pc = JMP;
        wr = 0;
        data_e = STO;
    end

    else begin
        sel = 0;
        rd = ALU_OP;
        ld_ir = 0;
        halt = 0;
        inc_pc = 0;
        ld_ac = ALU_OP;
        ld_pc = JMP;
        wr = STO;
        data_e = STO;
    end


end




endmodule