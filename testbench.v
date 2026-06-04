module universal_counter_tb;

reg clk;
reg rst;
reg enb;
reg [1:0] mode;

wire mod_2_counter;
wire [1:0] mod_4_counter;
wire [2:0] mod_8_counter;
wire [3:0] mod_16_counter;

universal_counter dut(
    .clk(clk),
    .rst(rst),
    .enb(enb),
    .mode(mode),
    .mod_2_counter(mod_2_counter),
    .mod_4_counter(mod_4_counter),
    .mod_8_counter(mod_8_counter),
    .mod_16_counter(mod_16_counter)
);

initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

initial begin
    rst  = 1;
    enb  = 0;
    mode = 2'b00;

    #10 rst = 0;
    #10 enb = 1;

    // MOD-2
    mode = 2'b00;
    #40;

    // MOD-4
    mode = 2'b01;
    #40;

    // MOD-8
    mode = 2'b10;
    #80;

    // MOD-16
    mode = 2'b11;
    #160;

    enb = 0;
    #20;

    $finish;
end

initial begin
    $dumpfile("waveform.vcd");
    $dumpvars(0, universal_counter_tb);
end

endmodule




