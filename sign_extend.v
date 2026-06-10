module sign_extend(rd_instruction, immext, immsrc);
    input [31:0] rd_instruction;
    output [31:0] immext;
    input immsrc;

    assign immext = (immsrc == 1'b1) ?
                {{20{rd_instruction[31]}}, rd_instruction[31:25], rd_instruction[11:7]} :
                {{20{rd_instruction[31]}}, rd_instruction[31:20]};

endmodule