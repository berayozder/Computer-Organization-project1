`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company:ITU Computer Engineering Department
// Engineer: Merve KUCUK & Beray Ozder
// 
// Create Date: 03/17/2024 12:38:17 PM
// Design Name: 
// Module Name: ArithmeticLogicUnit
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


module ArithmeticLogicUnit(
    input [15:0] A, B,
    input [4:0] FunSel,
    input WF,Clock,
    output reg [3:0] FlagsOut,
    output reg [15:0] ALUOut
    );
    reg [16:0] carry;
    reg [3:0] R;
    
    
    always @ (posedge Clock) begin
        FlagsOut <= R;
    end
    
    always @* begin
       if (WF)
       ALUOut  = 16'd0;
        case (FunSel)
            5'd0    : ALUOut[7:0] = A[7:0];
            5'd1    : ALUOut[7:0] = B[7:0];
            5'd2    : ALUOut[7:0] = ~A[7:0];
            5'd3    : ALUOut[7:0] = ~B[7:0];
            5'd4    : begin ALUOut[7:0] = A[7:0] + B[7:0]; 
                            carry = A[7:0] + B[7:0]; 
                            R[2] = carry[8]; 
                            R[0] = ~A[7] & ~B[7] & ALUOut[7] | A[7] & B[7] & ~ALUOut[7]; 
                      end
            5'd5    : begin ALUOut[7:0] = A[7:0] + B[7:0] + FlagsOut[2];
                                     carry = A[7:0] + B[7:0] + FlagsOut[2]; 
                                     R[2] = carry[8]; 
                                     R[0] <= ~A[7] & ~B[7] & ALUOut[7] | A[7] & B[7] & ~ALUOut[7];
                      end
            5'd6    : begin ALUOut[7:0] = A[7:0] - B[7:0]; 
                            carry = A[7:0] - B[7:0]; 
                            R[2] = carry[8]; 
                            R[0] = A[7] & ~B[7] & ~ALUOut[7] | ~A[7] & B[7] & ALUOut[7]; 
                      end
            5'd7    : ALUOut[7:0] = A[7:0] & B[7:0];
            5'd8    : ALUOut[7:0] = A[7:0] | B[7:0];
            5'd9    : ALUOut[7:0] = A[7:0] ^ B[7:0];
            5'd10   : ALUOut[7:0] = ~(A[7:0] & B[7:0]);
            5'd11   : begin ALUOut[7:0] = A[7:0] << 1; 
                            R[2] = A[7];
                      end
            5'd12   : begin ALUOut[7:0] = {A[7:0] >> 1 }; 
                            R[2] = A[0];
                      end
            5'd13   : begin ALUOut[7:0] = {A[7],A[7:1]};
                            R[2] = A[7];
                      end
            5'd14   : begin R[2] = A[7]; 
                            ALUOut[7:0] = {A[6:0], R[2]}; 
                      end
            5'd15   : begin R[2] = A[0];
                            ALUOut[7:0] = {R[2], A[7:1]};   
                      end
           
            5'd16    : ALUOut = A;
            5'd17    : ALUOut = B;
            5'd18    : ALUOut = ~A;
            5'd19    : ALUOut = ~B;
            5'd20    : begin ALUOut = A + B ; 
                          carry = A + B; 
                          R[2] = carry[16]; 
                          R[0] = ~A[15] & ~B[15] & ALUOut[15] | A[15] & B[15] & ~ALUOut[15]; 
                    end
          5'd21    : begin ALUOut = A + B + FlagsOut[2];
                                   carry = A + B+ FlagsOut[2]; 
                                   R[2] = carry[16]; 
                                   R[0] <= ~A[15] & ~B[15] & ALUOut[15] | A[15] & B[15] & ~ALUOut[15];
                    end
          5'd22    : begin ALUOut = A- B ; 
                          carry = A - B; 
                          R[2] = carry[16]; 
                          R[0] = A[15] & ~B[15] & ~ALUOut[15] | ~A[15] & B[15] & ALUOut[15]; 
                    end
          5'd23    : ALUOut = A & B;
          5'd24    : ALUOut = A | B;
          5'd25   : ALUOut = A ^ B;
          5'd26   : ALUOut = ~(A & B);
          5'd27   : begin ALUOut = A << 1; 
                          R[2] = A[15];
                    end
          5'd28   : begin ALUOut = {A >> 1 }; 
                          R[2] = A[0];
                    end
          5'd29   : begin ALUOut = {A[15],A[15:1]};
                          R[2] = A[15];
                    end
          5'd30   : begin R[2] = A[15]; 
                          ALUOut = {A[14:0], R[2]}; 
                    end
          5'd31   : begin R[2] = A[0];
                          ALUOut = {R[2], A[15:1]};   
                    end
        endcase
        
        if (ALUOut == 16'd0) begin
          R[3] = 1;
          end else begin
              R[3] = 0;
          end 
        if (FunSel < 5'd16) begin
            if (ALUOut[7] == 1 ) begin
                   ALUOut[15:8] = 7'b1111111;
            end else begin
           ALUOut[15:8] = 7'b0000000 ;
        end 
       end    
        if (ALUOut[15] == 1) begin
            R[1] = 1;
            end else begin
                R[1] = 0;
            end  
               
    end
endmodule