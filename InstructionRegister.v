`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company:ITU Computer Engineering Department
// Engineer: Merve KUCUK & Beray Ozder
// 
// Create Date: 03/17/2024 12:38:17 PM
// Design Name: 
// Module Name: InstructionRegister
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


module InstructionRegister(
    input [7:0] I,
    input Write,
    input LH,
    input Clock,
    output reg [15:0] IROut
    );
    always @ (posedge Clock)
        if (Write)
            case (LH)
                1'b0   : IROut[7:0] <= I[7:0];
                1'b1   : IROut[15:8] <= I[7:0];
            endcase
endmodule