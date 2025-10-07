module twos_compliment(
input [7:0] num,
output [7:0] complement
);
wire [6:0] carry;

full_adder lsb(
    .A(~num[0]),
    .B(1),
    .cin(0),
    .Y(complement[0]),
    .cout(carry[0])
);

full_adder second_bit(
    .A(~num[1]),
    .B(0),
    .cin(carry[0]),
    .Y(complement[1]),
    .cout(carry[1])
);

full_adder third_bit(
    .A(~num[2]),
    .B(0),
    .cin(carry[1]),
    .Y(complement[2]),
    .cout(carry[2])
);

full_adder fourth_bit(
    .A(~num[3]),
    .B(0),
    .cin(carry[2]),
    .Y(complement[3]),
    .cout(carry[3])
);

full_adder fifth_bit(
    .A(~num[4]),
    .B(0),
    .cin(carry[3]),
    .Y(complement[4]),
    .cout(carry[4])
);

full_adder sixth_bit(
    .A(~num[5]),
    .B(0),
    .cin(carry[4]),
    .Y(complement[5]),
    .cout(carry[5])
);

full_adder seventh_bit(
    .A(~num[6]),
    .B(0),
    .cin(carry[5]),
    .Y(complement[6]),
    .cout(carry[6])
);

full_adder msb(
    .A(~num[7]),
    .B(0),
    .cin(carry[6]),
    .Y(complement[7])
);

endmodule