`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company:ITU Computer Engineering Department
// Engineer: Merve KUCUK & Beray Ozder
// 
// Create Date: 03/17/2024 12:38:17 PM
// Design Name: 
// Module Name: AddressRegisterFile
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


module AddressRegisterFile(
        input [15:0] I,
        input [1:0] OutCSel,
        input [1:0] OutDSel,
        input [2:0] FunSel,
        input [2:0] RegSel,
        input Clock,
        output reg [15:0] OutC,
        output reg[15:0] OutD
    );
    
    wire [15:0] RegisterOutputs [0:2];
    
    Register PC(I,~RegSel[0], FunSel, Clock, RegisterOutputs[0]);
    Register AR(I,~RegSel[1], FunSel, Clock, RegisterOutputs[1]);
    Register SP(I,~RegSel[2], FunSel, Clock, RegisterOutputs[2]);
    
    //Conitnuous assignment of outputs
    always @*
    begin
        case (OutCSel)
            2'b00: OutC <= RegisterOutputs[0];
            2'b01: OutC <= RegisterOutputs[0];
            2'b10: OutC <= RegisterOutputs[1];
            2'b11: OutC <= RegisterOutputs[2];
        endcase
    end
    always @*
        begin
            case (OutDSel)
                2'b00: OutD <= RegisterOutputs[0];
                2'b01: OutD <= RegisterOutputs[0];
                2'b10: OutD <= RegisterOutputs[1];
                2'b11: OutD <= RegisterOutputs[2];
            endcase
        end
    
endmodule
