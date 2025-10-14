module ones_compliment(
    input [3:0] A,
    input [3:0] B,
    output [3:0] sum
);

wire [2:0] carry;
wire [2:0] second_carry;
wire [3:0] outs;
wire around;

full_adder lsbfirst(
    .A(A[0]),
    .B(B[0]),
    .cin(0),
    .Y(outs[0]),
    .cout(carry[0])
);

full_adder secbitfirst(
    .A(A[1]),
    .B(B[1]),
    .cin(carry[0]),
    .Y(outs[1]),
    .cout(carry[1])
);

full_adder thirdfirst(
    .A(A[2]),
    .B(B[2]),
    .cin(carry[1]),
    .Y(outs[2]),
    .cout(carry[2])
);

full_adder msbfirst(
    .A(A[3]),
    .B(B[3]),
    .cin(carry[2]),
    .Y(outs[3]),
    .cout(around)
);


full_adder lsbsecond(
    .A(outs[0]),
    .B(0),
    .cin(around),
    .Y(sum[0]),
    .cout(second_carry[0])
);

full_adder secbitsecond(
    .A(outs[1]),
    .B(0),
    .cin(second_carry[0]),
    .Y(sum[1]),
    .cout(second_carry[1])
);

full_adder thirdsecond(
    .A(outs[2]),
    .B(0),
    .cin(second_carry[1]),
    .Y(sum[2]),
    .cout(second_carry[2])
);

full_adder msbsecond(
    .A(outs[3]),
    .B(0),
    .cin(second_carry[2]),
    .Y(sum[3])
);

endmodule