`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 17.06.2026 16:27:13
// Design Name: 
// Module Name: alu_tb
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


`timescale 1ns / 1ps

module tb_alu_8bit;
    // Testbench Inputs (Registers)
    reg [7:0] operand_a;
    reg [7:0] operand_b;
    reg [3:0] alu_control;

    // Testbench Outputs (Wires)
    wire [7:0] alu_out;
    wire carry_out;
    wire zero_flag;

    // Instantiate the Unit Under Test (UUT)
    alu_8bit uut (
        .operand_a(operand_a),
        .operand_b(operand_b),
        .alu_control(alu_control),
        .alu_out(alu_out),
        .carry_out(carry_out),
        .zero_flag(zero_flag)
    );

    initial begin
        // Monitor setup to view output updates in the simulation console
        $monitor("Time=%0dt | Control=%b | A=%d, B=%d | Out=%d, Carry=%b, Zero=%b", 
                 $time, alu_control, operand_a, operand_b, alu_out, carry_out, zero_flag);

        // Test Case 1: Addition (10 + 5 = 15)
        operand_a = 8'd10; operand_b = 8'd5; alu_control = 4'b0000; #10;

        // Test Case 2: Subtraction with negative result simulation (5 - 10)
        operand_a = 8'd5; operand_b = 8'd10; alu_control = 4'b0001; #10;

        // Test Case 3: Bitwise AND
        operand_a = 8'b10101010; operand_b = 8'b11110000; alu_control = 4'b0100; #10;

        // Test Case 4: Logical Shift Left
        operand_a = 8'b00000101; operand_b = 8'd0; alu_control = 4'b1000; #10;

        // Test Case 5: Equality Check (False)
        operand_a = 8'd12; operand_b = 8'd15; alu_control = 4'b1011; #10;

        // Test Case 6: Equality Check (True triggering zero flag)
        operand_a = 8'd20; operand_b = 8'd20; alu_control = 4'b1011; #10;

        $finish;
    end
endmodule
