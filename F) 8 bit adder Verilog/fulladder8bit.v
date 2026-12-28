module fulladder_1bit(input a,b,cin,output sum,cout); // One bit full adder

assign sum = (a^b)^cin; 

assign cout = cin ? (a|b):(a&b);

endmodule

module fulladder_8bit // 8 bit full adder
( input [7:0] in1,
  input [7:0] in2,
  input cin,
  output [7:0] sum,
  output cout
);

wire [7:1] c; //  Wires for interconnecting adders

// Instantiation of 8 one bit adders

fulladder_1bit f0(.a(in1[0]),.b(in2[0]),.cin(cin),.sum(sum[0]),.cout(c[1]));
fulladder_1bit f1(.a(in1[1]),.b(in2[1]),.cin(c[1]),.sum(sum[1]),.cout(c[2]));
fulladder_1bit f2(.a(in1[2]),.b(in2[2]),.cin(c[2]),.sum(sum[2]),.cout(c[3]));
fulladder_1bit f3(.a(in1[3]),.b(in2[3]),.cin(c[3]),.sum(sum[3]),.cout(c[4]));
fulladder_1bit f4(.a(in1[4]),.b(in2[4]),.cin(c[4]),.sum(sum[4]),.cout(c[5]));
fulladder_1bit f5(.a(in1[5]),.b(in2[5]),.cin(c[5]),.sum(sum[5]),.cout(c[6]));
fulladder_1bit f6(.a(in1[6]),.b(in2[6]),.cin(c[6]),.sum(sum[6]),.cout(c[7]));
fulladder_1bit f7(.a(in1[7]),.b(in2[7]),.cin(c[7]),.sum(sum[7]),.cout(cout));

endmodule

module subtractor_8bit // 8 bit subtractor using adder
( input [7:0] in1,
  input [7:0] in2,
  input bin,
  output [7:0] diff,
  output bout,
  output cout
);

reg [7:0] in2_comp;

always @ (*) 
in2_comp = (~in2) + 1; // Using the 2's complement method

assign bout = (in1>=in2) ? 0:1;

fulladder_8bit sub(.in1(in1),.in2(in2_comp),.cin(bin),.sum(diff),.cout(cout)); // 8 bit adder instantiation


endmodule

// Testbench for testing 8 bit adder
module test_adder;

// For GTKwave simulation
initial begin
  $dumpfile("adder8.vcd");
  $dumpvars(0, test_adder);   
end


reg [7:0] in1;
reg [7:0] in2;
reg cin;
wire [7:0] sum;
wire cout;

fulladder_8bit full(.in1(in1),.in2(in2),.cin(cin),.sum(sum),.cout(cout));

initial begin
    in1 = 0;
    in2 = 0;
    cin = 0;
    
// This statement prints whenever one of the inside variables changes
    $monitor("time= %0t, in1= %0b, in2= %0b, cin= %0b, sum= %0b, cout= %0b",$time,in1,in2,cin,sum,cout);

    #10;
    in1 = 8'd255;
    in2 = 0;
    cin = 0;

     #10;
    in1 = 8'd255;
    in2 = 8'd255;
    cin = 0;

    #10;
    in1 = 8'd128;
    in2 = 8'd128;
    cin = 0;

    #10;
    in1 = 8'd127;
    in2 = 8'd1;
    cin = 0;

    #10;
    in1 = 8'h0F;
    in2 = 8'h1;
    cin = 0;

    #10;
    in1 = 8'h55;
    in2 = 8'h55;
    cin = 0;

    #10;
    in1 = 8'hAA;
    in2 = 8'h55;
    cin = 0;

#10 $finish;



end
endmodule

// Testbench for testing 8 bit subtractor
module test_subtractor;

// For GTKwave simulation
initial begin
  $dumpfile("subtractor8.vcd");
  $dumpvars(0, test_subtractor);   
end




reg [7:0] in1;
reg [7:0] in2;
reg bin;
wire [7:0] diff;
wire bout;
wire cout;

subtractor_8bit full_sub(.in1(in1),.in2(in2),.bin(bin),.diff(diff),.bout(bout),.cout(cout));

initial begin
    in1 = 0;
    in2 = 0;
    bin = 0;
    
// This statement prints whenever one of the inside variables changes
    $monitor("time= %0t, in1= %0b, in2= %0b, bin= %0b, diff= %0b, bout= %0b",$time,in1,in2,bin,diff,bout);

    #10;
    in1 = 8'd255;
    in2 = 0;
    bin = 0;

     #10;
    in1 = 8'd255;
    in2 = 8'd255;
    bin = 0;

    #10;
    in1 = 8'd0;
    in2 = 8'd128;
    bin = 0;

    #10;
    in1 = 8'd127;
    in2 = 8'd1;
    bin = 0;

    #10;
    in1 = 8'h0F;
    in2 = 8'h1;
    bin = 0;

    #10;
    in1 = 8'h54;
    in2 = 8'h55;
    bin = 0;

    #10;
    in1 = 8'hAA;
    in2 = 8'h55;
    bin = 0;

#10 $finish;



end
endmodule


