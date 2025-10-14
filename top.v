module top(
    input [9:0] sw,
    output [13:0] led
    );
    
    half_sub first(
        .A(sw[0]),
        .B(sw[1]),
        .Y(led[0]),
        .Bout(led[1])
        );
        
   ones_compliment second(
       .A(sw[5:2]),
       .B(sw[9:6]),
       .sum(led[5:2])
   );
    
  twos_compliment third(
      .num(sw[9:2]),
      .complement(led[13:6])
  );
    
    
endmodule 