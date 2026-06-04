module universal_counter(
    input clk,
    input rst,
    input enb,
    input [1:0] mode,

    output reg       mod_2_counter,
    output reg [1:0] mod_4_counter,
    output reg [2:0] mod_8_counter,
    output reg [3:0] mod_16_counter
);

reg [3:0] counter_internal;

always @(posedge clk) begin
    if (rst)
        counter_internal <= 4'b0000;
    else if (enb)
        counter_internal <= counter_internal + 1'b1;
end

always @(posedge clk) begin
    if (rst) begin
        mod_2_counter  <= 1'b0;
        mod_4_counter  <= 2'b00;
        mod_8_counter  <= 3'b000;
        mod_16_counter <= 4'b0000;
    end
    else begin
        case(mode)
            2'b00: begin
                mod_2_counter <= counter_internal[0];
            end

            2'b01: begin
                mod_4_counter <= counter_internal[1:0];
            end

            2'b10: begin
                mod_8_counter <= counter_internal[2:0];
            end

            2'b11: begin
                mod_16_counter <= counter_internal[3:0];
            end
        endcase
    end
end

endmodule