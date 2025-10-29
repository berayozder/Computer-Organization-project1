`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/13/2024 10:32:32 PM
// Design Name: 
// Module Name: CPUSystem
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

module CPUSystem(
    input Clock, Reset,
    output wire [7:0] T
    );
    wire [2:0] RF_OutASel, RF_OutBSel, RF_FunSel;
    wire [3:0] RF_RegSel,RF_ScrSel;
    wire [4:0] ALU_FunSel;
    wire [1:0] ARF_OutCSel, ARF_OutDSel;
    wire [2:0] ARF_FunSel;
    wire [2:0] ARF_RegSel;
    wire IR_LH, IR_Write,ALU_WF;
    wire Mem_WR, Mem_CS;
    wire [7:0] MemOut;
    wire [1:0] MuxASel, MuxBSel;
    wire MuxCSel;
    wire [3:0] FlagsOut;
    wire [15:0] IROut;
    ArithmeticLogicUnitSystem _ALUSystem(
        .RF_OutASel(RF_OutASel), 
        .RF_OutBSel(RF_OutBSel), 
        .RF_FunSel(RF_FunSel),
        .RF_RegSel(RF_RegSel),
        .RF_ScrSel(RF_ScrSel),
        .ALU_FunSel(ALU_FunSel),
        .ALU_WF(ALU_WF),
        .ARF_OutCSel(ARF_OutCSel), 
        .ARF_OutDSel(ARF_OutDSel), 
        .ARF_FunSel(ARF_FunSel),
        .ARF_RegSel(ARF_RegSel),
        .IR_LH(IR_LH),
        .IR_Write(IR_Write),
        .IROut(IROut),
        .Mem_WR(Mem_WR),
        .Mem_CS(Mem_CS),
        .MemOut(MemOut),
        .MuxASel(MuxASel),
        .MuxBSel(MuxBSel),
        .MuxCSel(MuxCSel),
        .FlagsOut(FlagsOut),
        .Clock(Clock)
        );
    ControlUnit CU (
            .IROut(IROut),
            .Clock(Clock),
            .Reset(Reset),
            .T(T),
            .FlagsOut(FlagsOut),
            .RF_OutASel(RF_OutASel),
            .RF_OutBSel(RF_OutBSel),
            .RF_FunSel(RF_FunSel),
            .RF_RegSel(RF_RegSel),
            .RF_ScrSel(RF_ScrSel),
            .ALU_FunSel(ALU_FunSel),
            .ALU_WF(ALU_WF),
            .ARF_OutCSel(ARF_OutCSel),
            .ARF_OutDSel(ARF_OutDSel),
            .ARF_FunSel(ARF_FunSel),
            .ARF_RegSel(ARF_RegSel),
            .IR_LH(IR_LH),
            .IR_Write(IR_Write),
            .Mem_WR(Mem_WR),
            .Mem_CS(Mem_CS),
            .MuxASel(MuxASel),
            .MuxBSel(MuxBSel),
            .MuxCSel(MuxCSel)
        );
endmodule
