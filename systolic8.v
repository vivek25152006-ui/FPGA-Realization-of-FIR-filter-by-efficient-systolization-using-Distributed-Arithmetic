module systolic8(
    input wire [3:0] addr0, addr1,
    input wire clk, rst, in_valid,
    output wire signed [16:0] partial_sum,
    output reg pvalid
);
reg signed [16:0] S0, S1;
reg pv0;
reg [3:0] c1;
wire signed [15:0] pe0, pe1;

room0 r0(addr0, pe0);
room1 r1(c1, pe1);

assign partial_sum = S1;

always @(posedge clk) begin
    if (rst) begin
        S0 <= 17'sd0; S1 <= 17'sd0;
        c1 <= 4'd0;
        pv0 <= 1'b0; pvalid <= 1'b0;
    end else begin
        S0 <= pe0;
        c1 <= addr1;
        pv0 <= in_valid;

        S1 <= S0 + pe1;
        pvalid <= pv0;
    end
end
endmodule
