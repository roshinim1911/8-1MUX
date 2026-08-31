module mux8to1(input I0,input I1,input I2,input I3,input I4,input I5,input I6,input I7,input s2,input s1,input s0,output y);
assign y = s2 ? (s1 ? (s0 ? I7 : I6) : (s0 ? I5 : I4))
              : (s1 ? (s0 ? I3 : I2) : (s0 ? I1 : I0));

endmodule
