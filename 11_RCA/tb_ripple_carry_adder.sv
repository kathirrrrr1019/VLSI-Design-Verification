module tb_ripple_carry_adder;

logic [3:0] A, B;
logic Cin;
logic [3:0] Sum;
logic Cout;

ripple_carry_adder DUT (
    .A(A),
    .B(B),
    .Cin(Cin),
    .Sum(Sum),
    .Cout(Cout)
);

initial begin

    $dumpfile("rca.vcd");
    $dumpvars(0, tb_ripple_carry_adder);

    A = 4'b0101; B = 4'b0011; Cin = 0;
    #10;

    A = 4'b1111; B = 4'b0001; Cin = 0;
    #10;

    A = 4'b1010; B = 4'b0101; Cin = 1;
    #10;

    A = 4'b1111; B = 4'b1111; Cin = 1;
    #10;

    $finish;

end

initial begin
    $monitor("A=%b B=%b Cin=%b | Cout=%b Sum=%b",
              A, B, Cin, Cout, Sum);
end

endmodule
