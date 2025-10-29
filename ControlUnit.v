`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/13/2024 10:29:31 PM
// Design Name: 
// Module Name: ControlUnit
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
module ControlUnit(
    input Clock,
    input Reset,
    input [15:0] IROut,
    output reg [7:0] T,
    input  [3:0] FlagsOut,
    output [2:0] RF_OutASel, RF_OutBSel, RF_FunSel,
    output  [3:0] RF_RegSel,RF_ScrSel,
    output reg [4:0] ALU_FunSel,
    output   ALU_WF,
    output    [1:0] ARF_OutCSel, ARF_OutDSel,
    output    [2:0] ARF_RegSel, ARF_FunSel,
    output   IR_LH, IR_Write,
    output   Mem_WR, Mem_CS,
    output   [1:0] MuxASel, MuxBSel,
    output   MuxCSel
    );
    reg [3:0] SC;
    reg [63:0] D;
    reg S;
    reg [0:3] DEC_reg,DSTREG;
    wire End;
    
    always @ (posedge Clock) begin
        if (~Reset | End | SC === 4'bx)
            SC <= 4'd0;
        else
            SC <= SC + 1;
    end
    always @ (SC) begin       
         T = 8'd0;      
         T[SC] = 1;     
    end 
    always @ (posedge T[2]) begin
        #0.1;
        D = 63'd0;
        D[IROut[15:10]] = 1;
        DEC_reg = 4'd15;
        DEC_reg[IROut[9:8]] = 0;
        DSTREG = 4'd15;
        DSTREG[IROut[7:6]] = 0;
        S = IROut[9];
    end
    
    assign RF_OutASel = (T[5] & (D[0] | (D[1]  & ~FlagsOut[3]) | (D[2]  & FlagsOut[3]) |((D[12] | D[13] | (D[15] | D[16] | D[21] |D[22] |D[23] | D[25] | D[26] | D[27] | D[28] | D[29])& ~IROut[5]) | D[33] )) | (T[4] & (D[7]| D[8] | D[9] | D[10]  | D[11] | D[14]) & ~IROut[8]) | ( (T[3] | T[4]) & (D[30]))   ? 3'b100 : ((T[3])& D[4]) | (T[4] & ( D[4] | D[7] | D[8] | D[9] | D[10] | D[11] | D[14])) & IROut[8])  |((T[3] | T[4])& D[19]) | (T[5] & D[30]) | ((T[6]|T[7]) & D[33])  ? {1'b0,IROut[9:8]}: (T[3] & (D[5] | D[6]  | D[7] | D[8] | D[9] | D[10] | D[11] | D[14] | D[24] ) & IROut[5]) | (T[5] & ((D[12]| D[13] |D[15] | D[16] | D[21] |D[22] |D[23] | D[25] | D[26] | D[27] | D[28] | D[29]) & IROut[5])) ? {1'b0,IROut[4:3]} :3'b000;
    assign RF_OutBSel =  T[5] & (D[0] | (D[1]  & ~FlagsOut[3]) | (D[2]  & FlagsOut[3]) |((D[12] | D[13] | D[15] | D[16] | D[21] |D[22] |D[23] | D[25] | D[26] | D[27] | D[28] | D[29]) & ~IROut[2]) | D[33] ) ? 3'b101 :  T[5] & ((D[12] | D[13]| D[15]  | D[16] | D[21] |D[22] |D[23] | D[25] | D[26] | D[27] | D[28] | D[29])& IROut[2]) ? {1'b0,IROut[1:0]} : 3'b000;
    assign RF_FunSel = (T[3] & D[3]) ? 3'b101 : (T[4] & (D[3] |D[18] )) | (T[3] & D[17]) ? 3'b110  : (T[4] & D[5] & IROut[8]) ? 3'b001 : (T[4] &  D[6] & IROut[8]) ? 3'b000  : (T[3] &  (D[20] | D[32])) | (T[4] &  (D[33])) ? 3'b100  : 3'b010 ;
    assign RF_ScrSel  = (T[4] & (D[0] | (D[1]  & ~FlagsOut[3]) | (D[2]  & FlagsOut[3]) | ((D[12]| D[13] | D[15] | D[16] | D[21] |D[22] |D[23] | D[25] | D[26] | D[27] | D[28] | D[29])  & ~IROut[2])| D[33] )) ? 4'b1011 : 4'b0111 ;
    assign RF_RegSel =  Reset ? 4'd0 : ((T[3] | T[4] | T[5]) & (D[5] | D[6] | D[7] | D[8] | D[9]| D[10] | D[11] | D[12]| D[13] | D[14] | D[15]  | D[16] | D[21] |D[22] |D[23] | D[24] | D[25] | D[26] | D[27] | D[28] | D[29]) & IROut[8])  ? DSTREG : (T[3] & (D[3] |D[17] |D[18]| D[20]| D[32] )) | (T[4] & (D[3]|D[18]))  ? DEC_reg : 4'b1111;
    always @ (posedge Clock) begin
        if ((D[0] | (T[5] & | D[33]) ))
            ALU_FunSel = 5'd20;
        if (D[3] | D[5]  | D[6] | D[30] | (T[3] & (D[7] | D[8] | D[9] | D[10]  | D[11] | D[14] | D[19]| D[24])) | (T[4] & D[19]) | ((T[6] |T[7]) & D[33]))
            ALU_FunSel = 5'd16;
        if ((T[4] & D[7]))
            ALU_FunSel = 5'd27;
        if ((T[4] & D[8]))
            ALU_FunSel = 5'd28;
        if ((T[4] & D[9]))
            ALU_FunSel = 5'd29;
        if ((T[4] & D[10]))
            ALU_FunSel = 5'd30;
        if ((T[4] & D[11]))
            ALU_FunSel = 5'd31;
        if ((T[5] & (D[12] | D[27] )))
            ALU_FunSel = 5'd23;
        if ((T[5] & (D[13] | D[28])))
            ALU_FunSel = 5'd24;
        if ((T[4] & D[14]))
            ALU_FunSel = 5'd18;
        if ((T[5] & (D[15] | D[29])))
            ALU_FunSel = 5'd25;
        if ((T[5] & D[16]))
            ALU_FunSel = 5'd26;
        if ((T[5] & (D[21] | D[25])))
            ALU_FunSel = 5'd20;
        if ((T[5] & D[22]))
            ALU_FunSel = 5'd21;
        if ((T[5] & (D[23] | D[26])))
            ALU_FunSel = 5'd22;
            end
    assign ALU_WF = (T[3]  & (D[24])) | (T[5]  & (D[25] | D[26] | D[27] | D[28] | D[29])) ? 1 :0;
    assign IR_Write = T[0] | T[1];
    assign IR_LH =  T[0]? 0: 1 ; 
    assign ARF_OutCSel = (T[4] & (D[0] | (D[1]  & ~FlagsOut[3]) | (D[2]  & FlagsOut[3])))|  (T[3]  & (D[30])) ? 2'b00 : (T[3]  & (D[5] | D[6] | D[7] | D[8] | D[9] | D[10] | D[11]  | D[12] | D[13] | D[14] | D[15]  | D[16] | D[21] |D[22] |D[23] | D[24] | D[25] | D[26] | D[27] | D[28] | D[29]) & ~IROut[5]) ? {IROut[4],~IROut[3]}  : (T[4]  & (D[7] | D[8] | D[9] | D[10] | D[11] | D[14]) & ~IROut[8]) ? {IROut[7],~IROut[6]}  : T[4]  & ((D[12] | D[13] | D[15] | D[16] | D[21] |D[22] |D[23] | D[25] | D[26] | D[27] | D[28] | D[29]) & ~IROut[2])  ? {IROut[1],~IROut[0]}  : (T[3] & D[33]) ?  2'b10 : 2'b01 ;
    assign ARF_OutDSel = T[0] | T[1] ? 2'b00 :  ((D[18] | D[19]) & (T[3]| T[4])) | ((T[6]|T[7]) & D[33] )  ? 2'b10: 2'b11;
    assign ARF_FunSel = (End | ((T[3] | T[4]) & (D[4]  | ( D[6] & ~IROut[8]))) ) ? 3'b000 : ( D[3] | (T[4] & D[5] & ~IROut[8]) | (T[0]|T[1]) | (T[3] & (D[19] | D[30]) ) | (T[4] & D[31] ) | (T[3] & D[18]) ? 3'b001 : T[2] | (T[3] & D[31] ) ? 3'b100 : (T[5] & D[31] ) ? 3'b110 : 3'b010 );
    assign ARF_RegSel = End ? 3'b111 :  (T[2]) | (((T[3] | T[4]  | T[5]) & (D[5] | D[6] | D[7] | D[8] | D[9] | D[10] | D[11] | D[12] | D[13] | D[14] | D[15] | D[16] | D[21] |D[22] |D[23] | D[24] | D[25] | D[26] | D[27] | D[28] | D[29])& ~IROut[8] & IROut[7]) & IROut[6]) | (T[3] & D[19]) | (T[5] & D[33]) | (T[3] & D[18])? (3'b101) : (((T[3] | T[4] | T[5]) & ( D[3] | D[4]) |( D[5] | D[6] | D[7] | D[8] | D[9] | D[10] | D[11] | D[12] | D[13] | D[14] | D[15] | D[16] | D[21] |D[22] |D[23] | D[24] | D[25] | D[26] | D[27] | D[28] | D[29])& ~IROut[8] & IROut[7]) &  ~IROut[6]) | (T[4] & D[31]) | (T[3] & D[30]) ? (3'b110): (3'b011);
    assign Mem_WR = ((T[3]| T[4]) & (D[4] | D[19] | D[30])) | ((T[6]|T[7]) & D[33]) ? 1: 0 ;
    assign Mem_CS = 0; 
    assign MuxBSel = (T[2]) ? 2'b11 : ((T[5] & (D[0] | (D[1]  & ~FlagsOut[3]) |((D[12] | D[13] | D[15] | D[16] | D[21] |D[22] |D[23] | D[24] | D[25] | D[26] | D[27] | D[28] | D[29]) & ~IROut[8]) | D[30] | D[33])) | (T[4] & ((D[7] | D[8] | D[9] | D[10] | D[11] | D[14]) & ~IROut[8])) | (T[3] & ((D[5] | D[6] | D[7] | D[8] | D[9] | D[10] | D[11] | D[12] | D[13] | D[14] | D[15]  | D[16] | D[21] |D[22] |D[23] | D[24] | D[25] | D[26]| D[27]| D[28] | D[29] | D[30])& IROut[5] & ~IROut[8])) ? 2'b00 :(T[3]|T[5])&D[31] ? 2'b10 : 2'b01) ;
    assign MuxASel = (T[3] & (D[0] | (D[1]  & ~FlagsOut[3]) | (D[2]  & FlagsOut[3]) | D[17] | D[20] | D[32]))  | (T[4] & D[33]) ? 2'b11 : (T[4] & (D[0] |(D[1] & ~FlagsOut[3])|(D[2] & FlagsOut[3]) |((D[12]| D[13] | D[15] | D[16] | D[21] |D[22] |D[23] | D[24] | D[25] | D[26]| D[27] | D[28] | D[29]) & ~IROut[2]))) | (T[3] & (((D[5] | D[6] | D[7] | D[8] | D[9] | D[10] | D[11] | D[12] | D[13] | D[14] | D[15]  | D[16] | D[21] |D[22] |D[23] | D[24] | D[25] | D[26]| D[27]| D[28] | D[29] | D[30])& ~IROut[5] & IROut[8]) | D[33]))   ? 2'b01 : ((T[4] | T[3]) & (D[3] | D[18])) ? 2'b10 : 2'b00 ;
    assign MuxCSel = (T[3] & (D[4])) | (T[4] & (D[19] | D[30])) | (T[7] & (D[33]))  ? 1'b1 : 1'b0 ;
    assign End = (T[5] & (D[0] |D[1] |D[2] |D[12] | D[13] | D[15] | D[16] | D[21] |D[22] |D[23] | D[25] | D[26] | D[27] | D[28] | D[29] | D[30]| D[31]))  | (T[4] & ( D[3] | D[4] | D[5] | D[6] | D[7] | D[8] | D[9] | D[10] | D[11] | D[14] | D[18])) | (T[3]  & (D[24] | D[17]  | D[20] | D[32]) ) ;
   
endmodule