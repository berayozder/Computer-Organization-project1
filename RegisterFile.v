`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company:ITU Computer Engineering Department
// Engineer: Merve KUCUK & Beray Ozder
// 
// Create Date: 03/17/2024 12:38:17 PM
// Design Name: 
// Module Name: RegisterFile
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


module RegisterFile(
    input [15:0] I,
    input [2:0] OutASel, OutBSel, FunSel,
    input [3:0] RegSel,ScrSel,
    input Clock,
    output reg [15:0] OutA, OutB
);
    wire [15:0] RegisterOutputs [0:3];
    wire [15:0] SRegisterOutputs [0:3];
    
    Register R1(I, ~RegSel[3], FunSel, Clock, RegisterOutputs [0]);
    Register R2(I, ~RegSel[2], FunSel, Clock, RegisterOutputs [1]);
    Register R3(I, ~RegSel[1], FunSel, Clock, RegisterOutputs [2]);
    Register R4(I, ~RegSel[0], FunSel, Clock, RegisterOutputs [3]);

// Instantiate Scratch Registers

    Register S1(I, ~ScrSel[3], FunSel, Clock, SRegisterOutputs [0]);
    Register S2(I, ~ScrSel[2], FunSel, Clock, SRegisterOutputs [1]);
    Register S3(I, ~ScrSel[1], FunSel, Clock, SRegisterOutputs [2]);
    Register S4(I, ~ScrSel[0], FunSel, Clock, SRegisterOutputs [3]);

// Assignment of outputs
always @*
begin
    case (OutASel)
        3'b000: OutA <= RegisterOutputs [0];
        3'b001: OutA <= RegisterOutputs [1];
        3'b010: OutA <= RegisterOutputs [2];
        3'b011: OutA <= RegisterOutputs [3];
        3'b100: OutA <= SRegisterOutputs [0];
        3'b101: OutA <= SRegisterOutputs [1];
        3'b110: OutA <= SRegisterOutputs [2];
        3'b111: OutA <= SRegisterOutputs [3];
    endcase
end

always @*
begin
    case (OutBSel)
        3'b000: OutB <= RegisterOutputs [0];
        3'b001: OutB <= RegisterOutputs [1];
        3'b010: OutB <= RegisterOutputs [2];
        3'b011: OutB <= RegisterOutputs [3];
        3'b100: OutB <= SRegisterOutputs [0];
        3'b101: OutB <= SRegisterOutputs [1];
        3'b110: OutB <= SRegisterOutputs [2];
        3'b111: OutB <= SRegisterOutputs [3];
    endcase
end

endmodule
