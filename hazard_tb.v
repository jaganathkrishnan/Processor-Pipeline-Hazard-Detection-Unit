`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/05/2026 12:11:16 AM
// Design Name: 
// Module Name: hazard_tb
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


`timescale 1ns/1ps

module hazard_tb;

reg E_MemRead;
reg [4:0] E_rd;
reg [4:0] D_rs1;
reg [4:0] D_rs2;

wire PCWrite;
wire FD_Write;
wire ControlMux;

hazard_detection uut (
    .E_MemRead(E_MemRead),
    .E_rd(E_rd),
    .D_rs1(D_rs1),
    .D_rs2(D_rs2),
    .PCWrite(PCWrite),
    .FD_Write(FD_Write),
    .ControlMux(ControlMux)
);

initial begin
    E_MemRead = 0;
    E_rd = 5;
    D_rs1 = 2;
    D_rs2 = 3;
    #10;

    E_MemRead = 1;
    E_rd = 2;
    D_rs1 = 2;
    D_rs2 = 7;
    #10;

    E_rd = 7;
    D_rs1 = 1;
    D_rs2 = 7;
    #10;

    E_rd = 4;
    D_rs1 = 1;
    D_rs2 = 2;
    #10;

    $finish;
end

endmodule
