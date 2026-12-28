module fulladder_1bit(input a,b,cin,output sum,cout);

assign sum = (a^b)^cin;

assign cout = cin ? (a|b):(a&b);

endmodule

module fulladder_8bit
( input signed [7:0] in1, // wire and reg are by default unsigned, so they are declared signed
  input signed [7:0] in2,
  input cin,
  output signed [7:0] sum,
  output cout,
  output overflow
);

wire [7:1] c;

fulladder_1bit f0(.a(in1[0]),.b(in2[0]),.cin(cin),.sum(sum[0]),.cout(c[1]));
fulladder_1bit f1(.a(in1[1]),.b(in2[1]),.cin(c[1]),.sum(sum[1]),.cout(c[2]));
fulladder_1bit f2(.a(in1[2]),.b(in2[2]),.cin(c[2]),.sum(sum[2]),.cout(c[3]));
fulladder_1bit f3(.a(in1[3]),.b(in2[3]),.cin(c[3]),.sum(sum[3]),.cout(c[4]));
fulladder_1bit f4(.a(in1[4]),.b(in2[4]),.cin(c[4]),.sum(sum[4]),.cout(c[5]));
fulladder_1bit f5(.a(in1[5]),.b(in2[5]),.cin(c[5]),.sum(sum[5]),.cout(c[6]));
fulladder_1bit f6(.a(in1[6]),.b(in2[6]),.cin(c[6]),.sum(sum[6]),.cout(c[7]));
fulladder_1bit f7(.a(in1[7]),.b(in2[7]),.cin(c[7]),.sum(sum[7]),.cout(cout));

// Additional overflow check
assign overflow = (in1[7]==in2[7])? ((sum[7]!=in1[7])? 1:0):0;


endmodule

module test_overflow;

initial begin
  $dumpfile("overflow.vcd");
  $dumpvars(0, test_overflow);   
end

reg signed [7:0] in1;
reg signed [7:0] in2;
reg cin;
wire signed [7:0] sum;
wire cout;
wire overflow;

fulladder_8bit full(.in1(in1),.in2(in2),.cin(cin),.sum(sum),.cout(cout),.overflow(overflow));


initial begin

    in1 = 0;
    in2 = 0;
    cin = 0;


    $monitor("time= %0t, in1= %0b, in2= %0b, cin= %0b, sum= %0b, overflow=%0b",$time,in1,in2,cin,sum,overflow);

    #10;
    in1 = 8'sd127;
    in2 = 8'sd1;
    cin = 0;

    #10;
    in1 = 8'sd127;
    in2 = 8'sd127;
    cin = 0;

    #10;
    in1 = 8'sd64;
    in2 = 8'sd64;
    cin = 0;

    #10;
    in1 = -8'sd128;
    in2 = -8'sd1;
    cin=0;

    #10;
     in1 = -8'sd128;
    in2 = -8'sd128;
    cin=0;

    #10;
    in1 = 8'sd63;
    in2 = 8'sd64;
    cin = 0;

    #10;
    in1 = -8'sd64;
    in2 = -8'sd64;
    cin = 0;

#10 $finish;

end

endmodule