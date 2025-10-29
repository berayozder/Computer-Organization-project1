`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/05/2024 05:24:51 PM
// Design Name: 
// Module Name: ControlUnitSim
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


module ControlUnitSim();
   wire [2:0] RF_OutASel, RF_OutBSel, RF_FunSel;
    wire [3:0] RF_RegSel,RF_ScrSel; 
    wire [4:0] ALU_FunSel;
    wire ALU_WF;
    wire [1:0] ARF_OutCSel, ARF_OutDSel;
    wire [2:0] ARF_FunSel;
    wire [2:0] ARF_RegSel;
    wire IR_LH, IR_Write;
    wire Mem_WR, Mem_CS;
    wire [1:0] MuxASel, MuxBSel;
    wire MuxCSel;
    wire [3:0] FlagsOut;
    reg [15:0] IROut;
        reg Clock,Reset;
        wire [7:0] T;
        ControlUnit CU (
                    .Clock(Clock),
                    .Reset(Reset),
                    .T(T),
                    .FlagsOut(FlagsOut),
                    .IROut(IROut),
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
        always begin
            Clock = 1; #5; Clock = 0; #5;
              // 10ns period
        end
        initial begin
             Reset = 1;
                IROut <= 16'b0000000000011100; #40;
                IROut <= 16'b0100010000000000; #40;
                IROut <= 16'b0101000000001010; #40;
                IROut <= 16'b0100010100000000; #40;
                IROut <= 16'b0101000000000000; #40;
        end
endmodule
