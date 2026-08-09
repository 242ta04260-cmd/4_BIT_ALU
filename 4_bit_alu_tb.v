`timescale 1ns/1ps

module alu_4bit_tb;

    reg  [3:0] A;
    reg  [3:0] B;
    reg  [2:0] ALU_Sel;

    wire [3:0] Result;
    wire       Carry;
    wire       Zero;

    // Instantiate ALU
    alu_4bit uut (
        .A(A),
        .B(B),
        .ALU_Sel(ALU_Sel),
        .Result(Result),
        .Carry(Carry),
        .Zero(Zero)
    );

    // Task for displaying results
    task test_operation;
        input [3:0] a;
        input [3:0] b;
        input [2:0] sel;

        begin
            A = a;
            B = b;
            ALU_Sel = sel;

            #10;

            $display(
                "A=%b  B=%b  SEL=%b  RESULT=%b  CARRY=%b  ZERO=%b",
                A, B, ALU_Sel, Result, Carry, Zero
            );
        end
    endtask

    initial begin

        $display("==============================================");
        $display("             4-BIT ALU TESTBENCH             ");
        $display("==============================================");

        // Addition
        test_operation(4'b0011, 4'b0010, 3'b000);

        // Subtraction
        test_operation(4'b0110, 4'b0011, 3'b001);

        // AND
        test_operation(4'b1100, 4'b1010, 3'b010);

        // OR
        test_operation(4'b1100, 4'b1010, 3'b011);

        // XOR
        test_operation(4'b1100, 4'b1010, 3'b100);

        // NOT
        test_operation(4'b1010, 4'b0000, 3'b101);

        // Left Shift
        test_operation(4'b1011, 4'b0000, 3'b110);

        // Right Shift
        test_operation(4'b1011, 4'b0000, 3'b111);

        $display("==============================================");
        $display("             SIMULATION COMPLETE              ");
        $display("==============================================");

        $finish;
    end

endmodule
