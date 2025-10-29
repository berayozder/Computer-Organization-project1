`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company:ITU Computer Engineering Department
// Engineer: Merve KUCUK & Beray Ozder
// 
// Create Date: 03/17/2024 12:38:17 PM
// Design Name: 
// Module Name: Register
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


module Register(
    input [15:0] I,
    input E,
    input [2:0] FunSel,
    input Clock,
    output reg [15:0] Q
    );
    
    always @ (posedge Clock)
        if (E)
            case (FunSel)
                3'b000   : Q <= Q - 1;
                3'b001   : Q <= Q + 1;
                3'b010   : Q <= I;
                3'b011   : Q <= 16'h0;
                3'b100   : begin 
                               Q[15:8] <= 8'd0;
                               Q[7:0] <= I[7:0];
                           end
                3'b101   : begin 
                             Q[7:0] <= I[7:0];
                           end
                3'b110   : begin
                            Q[15:8] <= I[7:0];
                          end
                3'b111   : begin 
                               Q[15:8] <= I[7];
                               Q[7:0] <= I[7:0];
                           end
            endcase
endmodule
