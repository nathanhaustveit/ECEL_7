module half_sub(
    input A,
    input B,
    output Y, 
    output Bout
);

assign Y =  A ^ B;
assign Bout = ~A & B;


endmodule 