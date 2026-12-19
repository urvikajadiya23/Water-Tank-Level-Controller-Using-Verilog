`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11.07.2026 11:25:14
// Design Name: 
// Module Name: Water_Controller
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


module Water_Controller(
input clk,
input reset,
input HIGH,
input LOW,
input dry_run,
output reg motor
    );

parameter motor_on=1'b1;
parameter motor_off =1'b0;
reg state,next_state;

always@(posedge clk or posedge reset)
begin
if(reset)
state<= motor_off;
else
state<= next_state;
end

always @(*) begin
    if (dry_run)
        next_state = motor_off;

else begin
case(state)

motor_on: begin
case ({HIGH, LOW})
 2'b11: next_state = motor_off; // Tank full
 2'b10: next_state = motor_off; // Sensor fault
 default: next_state = motor_on; 
 endcase
 end

motor_off: begin
case ({HIGH, LOW})
2'b00: next_state = motor_on;  // Tank empty
default: next_state = motor_off; 
endcase
end

default:
next_state = motor_off;
endcase
end
end

always @(*) begin
    motor = state;
end
endmodule
