module Encrypt(
    input [63:0]  plaintext  ,
    input [63:0]  secretKey  ,
    output [63:0] ciphertext 
);
wire [63:0] pr1; 
wire [63:0] pr2;
wire [63:0] pr3;
wire [63:0] pr4;
wire [63:0] pr5;
wire [63:0] pr6;
wire [63:0] pr7;
wire [63:0] pr8;
wire [63:0] pr9;
wire [63:0] pr10;

wire [63:0] sk1; 
wire [63:0] sk2;
wire [63:0] sk3;
wire [63:0] sk4;
wire [63:0] sk5;
wire [63:0] sk6;
wire [63:0] sk7;
wire [63:0] sk8;
wire [63:0] sk9;
wire [63:0] sk10;

AddRoundKey r0(plaintext, secretKey, pr1);

NextKey nk1(secretKey, sk1);
Round r1(pr1, sk1, pr2);

NextKey nk2(sk1, sk2);
Round r2(pr2, sk2, pr3);

NextKey nk3(sk2, sk3);
Round r3(pr3, sk3, pr4);

NextKey nk4(sk3, sk4);
Round r4(pr4, sk4, pr5);

NextKey nk5(sk4, sk5);
Round r5(pr5, sk5, pr6);

NextKey nk6(sk5, sk6);
Round r6(pr6, sk6, pr7);

NextKey nk7(sk6, sk7);
Round r7(pr7, sk7, pr8);

NextKey nk8(sk7, sk8);
Round r8(pr8, sk8, pr9);

NextKey nk9(sk8, sk9);
Round r9(pr9, sk9, pr10);

NextKey nk10(sk9, sk10);
Round r10(pr10, sk10, ciphertext);


endmodule


module Round(
    input  [63:0] currentState ,
    input  [63:0] roundKey     ,
    output [63:0] nextState    
);
wire [63:0] cs1;
wire [63:0] Sr;

genvar i;
generate
    for(i = 0; i < 16; i = i + 1) begin : xten
        SBox sb(currentState[(4*(i+1)-1):(4*i)], cs1[(4*(i+1)-1):(4*i)]);
    end
endgenerate

ShiftRows shi(cs1,Sr);

AddRoundKey adro(Sr, roundKey, nextState);
endmodule

module SBox(
    input [3:0]in ,
    output [3:0]out
);
// Fill SBox logic here

assign out[3] = (!in[3] & !in[2] & !in[1] & in[0]) | (in[3] & !in[2] & !in[1] & !in[0]) | (in[3] & in[2] & in[0]) | (!in[3] & in[2] & !in[0]) | (!in[3] & in[2] & in[1]) | (in[3] & in[1] & in[0]);
assign out[2] = (!in[3] & !in[1] & !in[0]) | (in[3] & in[2] & !in[1]) | (!in[3] & in[2] & !in[0]) | (!in[2] & in[1] & in[0]) | (in[3] & !in[2] & in[1]);
assign out[1] = (!in[1] & in[0]) | (!in[3] & !in[2] & !in[1]) | (in[3] & !in[2] & !in[0]) | (!in[3] & in[2] & in[1] & !in[0]);
assign out[0] = (in[2] & !in[1] & !in[0]) |(!in[3] & !in[1] & in[0]) | (in[3] & in[2] & in[1]) | (in[2] & in[1] & !in[0]) | (in[3] & in[1] & !in[0]);

endmodule

module NextKey(
    input  [63:0] currentKey,
    output [63:0] nextKey
);
assign nextKey[63:0] = {currentKey[59:0],currentKey[63:60]};
endmodule

module ShiftRows(
    input  [63:0] currentState ,
    output [63:0] nextState    
);
    // Fill shift row logic here
assign nextState[63:48] = {currentState[51:48],currentState[63:60],currentState[59:56],currentState[55:52]};
assign nextState[47:32] = {currentState[39:36],currentState[35:32],currentState[47:44],currentState[43:40]};
assign nextState[31:16] = {currentState[27:24],currentState[23:20],currentState[19:16],currentState[31:28]};
assign nextState[15:0]  = currentState[15:0];
endmodule

module AddRoundKey(
    input  [63:0] currentState ,
    input  [63:0] roundKey     ,
    output [63:0] nextState    
);
assign nextState[63:0] = currentState[63:0] ^ roundKey[63:0];
endmodule
