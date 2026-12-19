`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12.07.2026 16:38:27
// Design Name: 
// Module Name: Water_controller_tb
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


module Water_controller_tb;
        reg clk;
        reg reset;
        reg HIGH;
        reg LOW;
        reg dry_run;
    
        wire motor;
    
        // Instantiate DUT
        Water_Controller DUT (
            .clk(clk),
            .reset(reset),
            .HIGH(HIGH),
            .LOW(LOW),
            .dry_run(dry_run),
            .motor(motor)
        );
    
        // Clock Generation (10 ns period)
        initial begin
            clk = 0;
            forever #5 clk = ~clk;
        end
        
        initial begin
            reset   = 1;
            HIGH    = 0;
            LOW     = 0;
            dry_run = 0;
    
            #20;
            reset = 0;
 
            HIGH = 0;
            LOW  = 0;
            #40;
    
            HIGH = 0;
            LOW  = 1;
            #40;
    
            HIGH = 1;
            LOW  = 1;
            #40;
 
            HIGH = 0;
            LOW  = 1;
            #40;

            HIGH = 0;
            LOW  = 0;
            #40;
    
            dry_run = 1;
            #40;
    
            dry_run = 0;

            HIGH = 0;
            LOW  = 0;
            #40;
    
            $finish;
        end
    
    endmodule
