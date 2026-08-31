module tb_mux8to1;

reg I0, I1, I2, I3, I4, I5, I6, I7;
reg s2, s1, s0;

wire y;

mux8to1 m1(
    .I0(I0),
    .I1(I1),
    .I2(I2),
    .I3(I3),
    .I4(I4),
    .I5(I5),
    .I6(I6),
    .I7(I7),
    .s2(s2),
    .s1(s1),
    .s0(s0),
    .y(y)
);

initial begin

    I0 = 0;
    I1 = 1;
    I2 = 0;
    I3 = 1;
    I4 = 0;
    I5 = 1;
    I6 = 0;
    I7 = 1;

    $display("s2 s1 s0 | y");
    $display("------------");
    $dumpfile("dump.vcd");
    $dumpvars(0,tb_mux8to1);

    s2 = 0; s1 = 0; s0 = 0;
    #10;

    s2 = 0; s1 = 0; s0 = 1;
    #10;

    s2 = 0; s1 = 1; s0 = 0;
    #10;

    s2 = 0; s1 = 1; s0 = 1;
    #10;

    s2 = 1; s1 = 0; s0 = 0;
    #10;

    s2 = 1; s1 = 0; s0 = 1;
    #10;

    s2 = 1; s1 = 1; s0 = 0;
    #10;

    s2 = 1; s1 = 1; s0 = 1;
    #10;

    $finish;

end

always @(s2 or s1 or s0) begin
    #1;
    $display("%b  %b  %b  | %b", s2, s1, s0, y);
end

endmodule