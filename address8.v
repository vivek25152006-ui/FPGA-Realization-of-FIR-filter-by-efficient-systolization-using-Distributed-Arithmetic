module address8 (
    input wire [7:0] x0,
    input wire [7:0] x1,
    input wire [7:0] x2,
    input wire [7:0] x3,
    input wire [7:0] x4,
    input wire [7:0] x5,
    input wire [7:0] x6,
    input wire [7:0] x7,
    input wire clk, rst,
    output reg [3:0] addr0,
    output reg [3:0] addr1
);
reg [2:0] bit_index;

always @(posedge clk) begin
    if (rst) begin
        addr0 <= 4'b0;
        addr1 <= 4'b0;
        bit_index <= 3'b111;
    end
    else begin
        addr0 <= {x3[bit_index], x2[bit_index],
                  x1[bit_index], x0[bit_index]};

        addr1 <= {x7[bit_index], x6[bit_index],
                  x5[bit_index], x4[bit_index]};

        bit_index <= bit_index - 1;
    end
end
endmodule
