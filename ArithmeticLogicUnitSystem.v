`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company:ITU Computer Engineering Department
// Engineer: Merve KUCUK & Beray Ozder
// 
// Create Date: 03/17/2024 12:38:17 PM
// Design Name: 
// Module Name: ArithmeticLogicUnitSystem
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
module MUX_AB(
    input [1:0] MuxSel,
    input [15:0] I0, I1, I2, I3,
    output reg [15:0] MuxOut
);
    
    always@(*) begin
        case(MuxSel)
            2'b00: MuxOut <= I0;
            2'b01: MuxOut <= I1;
            2'b10: MuxOut <= I2;
            2'b11: MuxOut <= I3;
            default: MuxOut <= I0;
        endcase
    end     
endmodule

module MUX_C(
    input MuxSel,
    input [7:0] I0, I1,
    output reg [7:0] MuxOut
);
    
    always@(*) begin
        case(MuxSel)
            2'b00: MuxOut <= I0;
            2'b01: MuxOut <= I1;
            default: MuxOut <= I0;
        endcase
    end
endmodule

module ArithmeticLogicUnitSystem(
    //RF
    input  [2:0] RF_OutASel,
    input  [2:0] RF_OutBSel, 
    input  [2:0] RF_FunSel,
    input  [3:0] RF_RegSel,
    input  [3:0] RF_ScrSel,
    //ARF
    input  [1:0] ARF_OutCSel,
    input  [1:0] ARF_OutDSel, 
    input  [2:0] ARF_FunSel,
    input  [2:0] ARF_RegSel,
    //ALU 
    input [4:0] ALU_FunSel,
    input ALU_WF,
    output [3:0] FlagsOut,
    //IR
    input  IR_LH,
    input  IR_Write,
    output [15:0] IROut,
    //Memory
    input Mem_WR, //Read = 0, Write = 1
    input  Mem_CS, //Chip is enable when cs = 0
    output [7:0] MemOut,
    // MUX A
    input [1:0] MuxASel,    
    //MUX B
    input [1:0] MuxBSel,
    //MUX C
    input  MuxCSel,
    input Clock
);
    wire [15:0] MuxBOut;
    wire [7:0] MuxCOut;
    wire [15:0]Address;
    wire [15:0] IROut16;
    wire [15:0] MemOut16;
    wire [15:0] MuxAOut;
    wire [15:0] ALUOut;
    wire [15:0] OutA;
    wire [15:0] OutB;
    wire [15:0] OutC;
    wire [15:0] OutD;

assign Address = OutD;   
assign MemOut16 = {8'b00000000, MemOut[7:0]};
assign IROut16 = {8'b00000000, IROut[7:0]};

    RegisterFile RF(
        MuxAOut,
        RF_OutASel,
        RF_OutBSel,
        RF_FunSel,
        RF_RegSel,
        RF_ScrSel,
        Clock,
        OutA,
        OutB
    );
    
    AddressRegisterFile ARF(
        MuxBOut,
        ARF_OutCSel,
        ARF_OutDSel,
        ARF_FunSel,
        ARF_RegSel,
        Clock,
        OutC,
        OutD
    );
    
    ArithmeticLogicUnit ALU (
        OutA,
        OutB,
        ALU_FunSel,
        ALU_WF,
        Clock,
        FlagsOut,
        ALUOut
    );
    
    InstructionRegister IR (
        MemOut,
        IR_Write,
        IR_LH,
        Clock,
        IROut
    );
    
    Memory MEM (
        Address,
        MuxCOut,
        Mem_WR,
        Mem_CS,
        Clock,
        MemOut
    );
    
    MUX_AB MuxA (
        MuxASel,
        ALUOut,
        OutC,
        MemOut16,
        IROut16,
        MuxAOut
    );

    MUX_AB MuxB(
        MuxBSel,
        ALUOut,
        OutC,
        MemOut16,
        IROut16,
        MuxBOut
    );        
    
    MUX_C MuxC(
        MuxCSel,
        ALUOut[7:0],
        ALUOut[15:8],
        MuxCOut
    );
endmodule
