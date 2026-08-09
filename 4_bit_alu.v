`timescale 1ns/1ps

module alu_4bit (
    input  [3:0] A,
    input  [3:0] B,
    input  [2:0] ALU_Sel,

    output reg [3:0] Result,
    output reg       Carry,
    output            Zero
);

    always @(*) begin

        // Default values
        Result = 4'b0000;
        Carry  = 1'b0;

        case (ALU_Sel)

            // 000 - Addition
            3'b000: begin
                {Carry, Result} = A + B;
            end

            // 001 - Subtraction
            3'b001: begin
                Result = A - B;
                Carry  = (A < B);   // Borrow
            end

            // 010 - AND
            3'b010: begin
                Result = A & B;
            end

            // 011 - OR
            3'b011: begin
                Result = A | B;
            end

            // 100 - XOR
            3'b100: begin
                Result = A ^ B;
            end

            // 101 - NOT
            3'b101: begin
                Result = ~A;
            end

            // 110 - Left Shift
            3'b110: begin
                Carry = A[3];
                Result = A << 1;
            end

            // 111 - Right Shift
            3'b111: begin
                Carry = A[0];
                Result = A >> 1;
            end

            default: begin
                Result = 4'b0000;
                Carry  = 1'b0;
            end

        endcase
    end

    // Zero flag
    assign Zero = (Result == 4'b0000);

endmodule
