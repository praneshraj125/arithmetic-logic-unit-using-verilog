`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 17.06.2026 16:27:13
// Design Name: 
// Module Name: alu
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

// Module: alu_8bit
// Description: An 8-bit Arithmetic Logic Unit supporting arithmetic, logic, and shift operations.
module alu_8bit (
    input  [7:0] operand_a,   // 8-bit Input Operand A
    input  [7:0] operand_b,   // 8-bit Input Operand B
    input  [3:0] alu_control, // 4-bit Selection Control Opcode
    output reg [7:0] alu_out, // 8-bit Result Output
    output reg carry_out,     // 1-bit Carry Flag Output
    output zero_flag          // 1-bit Zero Detection Flag
);

    // Continuous assignment for Zero Flag (high if output is exactly 0)
    assign zero_flag = (alu_out == 8'b0);

    // Combinational block evaluating operations based on control signals
    always @(*) begin
        // Defaults to avoid latch generation
        alu_out   = 8'b0;
        carry_out = 1'b0;

        case (alu_control)
            // --- Arithmetic Operations ---
            4'b0000: begin // Addition
                {carry_out, alu_out} = operand_a + operand_b;
            end
            4'b0001: begin // Subtraction
                {carry_out, alu_out} = operand_a - operand_b;
            end
            4'b0010: begin // Multiplication
                alu_out = operand_a * operand_b;
            end
            4'b0011: begin // Division
                if (operand_b != 0) 
                    alu_out = operand_a / operand_b;
                else 
                    alu_out = 8'b0; // Error handling for division by zero
            end

            // --- Logical Operations ---
            4'b0100: alu_out = operand_a & operand_b;  // Bitwise AND
            4'b0101: alu_out = operand_a | operand_b;  // Bitwise OR
            4'b0110: alu_out = operand_a ^ operand_b;  // Bitwise XOR
            4'b0111: alu_out = ~(operand_a | operand_b); // Bitwise NOR

            // --- Shift Operations ---
            4'b1000: alu_out = operand_a << 1;         // Logical Shift Left (LSL)
            4'b1001: alu_out = operand_a >> 1;         // Logical Shift Right (LSR)

            // --- Comparison Operations ---
            4'b1010: alu_out = (operand_a < operand_b) ? 8'd1 : 8'd0; // Less Than
            4'b1011: alu_out = (operand_a == operand_b) ? 8'd1 : 8'd0; // Equal To

            default: alu_out = 8'b0;
        endcase
    end
endmodule

