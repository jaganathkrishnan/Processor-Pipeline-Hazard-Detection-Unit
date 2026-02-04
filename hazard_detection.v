`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/05/2026 12:03:23 AM
// Design Name: 
// Module Name: hazard_detection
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


module hazard_detection(
    input E_MemRead,        
    input [4:0] E_rd,          
    input [4:0] D_rs1,         
    input [4:0] D_rs2,

    output reg PCWrite,
    output reg FD_Write,       
    output reg ControlMux
);

always @(*) begin
    if (E_MemRead &&
       ((E_rd == D_rs1) ||
        (E_rd == D_rs2)) &&
        (E_rd != 0))
    begin
        PCWrite  = 0;   
        FD_Write = 0;   
        ControlMux = 1; 
    end
    else begin
        PCWrite  = 1;
        FD_Write = 1;
        ControlMux = 0;
    end
end

endmodule

