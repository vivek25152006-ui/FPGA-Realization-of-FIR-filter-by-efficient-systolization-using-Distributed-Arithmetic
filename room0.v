module room0 (
    input wire [3:0] addr,
    output reg signed [15:0] rom_out
);

always @(*) begin
    case (addr)
        4'b0000: rom_out = 16'sd0;
        4'b0001: rom_out = -16'sd43;
        4'b0010: rom_out = 16'sd865;
        4'b0011: rom_out = 16'sd822;
        4'b0100: rom_out = 16'sd5105;
        4'b0101: rom_out = 16'sd5062;
        4'b0110: rom_out = 16'sd5970;
        4'b0111: rom_out = 16'sd5927;
        4'b1000: rom_out = 16'sd10461;
        4'b1001: rom_out = 16'sd10418;
        4'b1010: rom_out = 16'sd11326;
        4'b1011: rom_out = 16'sd11283;
        4'b1100: rom_out = 16'sd15566;
        4'b1101: rom_out = 16'sd15523;
        4'b1110: rom_out = 16'sd16431;
        4'b1111: rom_out = 16'sd16388;
        default: rom_out = 16'sd0;
    endcase
end

endmodule
