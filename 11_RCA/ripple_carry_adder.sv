module ripple_carry_adder(
    input logic [3:0] A,
    input logic [3:0] B,
    input logic Cin,
    output logic [3:0] Sum,
    output logic Cout
);
logic [2:0] carry;
full_adder FA0 (
    .A(A[0]),
    .B(B[0]),
    .Cin(Cin),
    .sum(Sum[0]),
    .cout(carry[0])
);

full_adder FA1 (
    .A(A[1]),
    .B(B[1]),
    .Cin(carry[0]),
    .sum(Sum[1]),
    .cout(carry[1])
);

full_adder FA2 (
    .A(A[2]),
    .B(B[2]),
    .Cin(carry[1]),
    .sum(Sum[2]),
    .cout(carry[2])
);

full_adder FA3 (
    .A(A[3]),
    .B(B[3]),
    .Cin(carry[2]),
    .sum(Sum[3]),
    .cout(Cout)
);
endmodule
