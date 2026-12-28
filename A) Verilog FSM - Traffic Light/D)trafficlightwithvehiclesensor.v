module trafficlight
( input clk,
  input reset,
  input side_sensor,
  output reg [2:0] main,
  output reg [2:0] side
);

// State Encoding
localparam [1:0] M_Green_S_Red = 2'b00,
                 M_Yellow_S_Red = 2'b01,
                 M_Red_S_Green = 2'b10,
                 M_Red_S_Yellow = 2'b11;

localparam [3:0] T_Green = 4'd9,  // Time duration for green light
                 T_Yellow = 4'd3; // Time duration for yellow light

// Internal signals
reg cnt_reset;                     // count reset
reg [1:0] cur_state,next_state;    // current state and next state
reg [3:0] count;                    // 4 bit counter


// Sequential clocked always block that updates the state register and count
always @ (posedge clk) begin

    if(reset) begin
        cur_state <= M_Green_S_Red;
        count <= 4'd0;
    end

      else begin
          //This condition changes the next state to M_Green_S_Red if vehicle sensor is on and next state is going to be M_Red_S_Green
        if(cnt_reset)begin
            if(side_sensor && (next_state==M_Red_S_Green))begin 
                 next_state = M_Green_S_Red;
            end
           cur_state <= next_state;
           count <= 4'd0;
          
        end

        else begin
            if(side_sensor && (next_state==M_Red_S_Green))begin
                 next_state = M_Green_S_Red;
            end
            cur_state <= next_state;
            count <= count+1;
        end
end
end

// Combinational always block that decides the next state and also determines outputs 
always @ (*) begin

next_state = cur_state;
main[0] = 0;
main[1] = 0;
main[2] = 0;
side[0] = 0;
side[1] = 0;
side[2] = 0;
 cnt_reset = 1'b0;

// Case statement for each state that decides whether to remain in currrent state or change to the next state
case(cur_state) 

    M_Green_S_Red:begin

        main[2]=1;
        side[0]=1;


        if(count==T_Green)begin   // If count has reached 9 change to the next state
            next_state =  M_Yellow_S_Red;
            cnt_reset = 1'b1;    
        end   
    end

    M_Yellow_S_Red:begin

        main[1]=1;
        side[0]=1;

         if(count==T_Yellow)begin   // If count has reached 3 change to the next state
            next_state =  M_Red_S_Green;
            cnt_reset = 1'b1;
        end
    end
    
     M_Red_S_Green:begin

        main[0]=1;
        side[2]=1;

         if(count==T_Green)begin    // If count has reached 10 change to the next state
            next_state =  M_Red_S_Yellow;
            cnt_reset = 1'b1;
        end
    end

     M_Red_S_Yellow:begin

        main[0]=1;
        side[1]=1;

         if(count==T_Yellow)begin     // If count has reached 3 change to the next state
            next_state =  M_Green_S_Red;
            cnt_reset = 1'b1;
        end
    end
endcase
end
endmodule

module test;



reg clk,reset,side_sensor;
wire [2:0] main,side;

// Instantiation of the module 
trafficlight t0(.clk(clk),.reset(reset),.side_sensor(side_sensor),.main(main),.side(side));

// Setting the clock with 20 time period
always #10 clk = ~clk;

initial begin

    $dumpfile("trafficlightwithsensor.vcd");  
    $dumpvars(0, test);

     // This statement prints every time one of the variables inside changes
    $monitor("time=[%0t],clk= %0b,reset= %0b,main[0]= %0b,main[1]= %0b,main[2]= %0b,side[0]= %0b,side[1]= %0b,side[2]= %0b",$time,clk,reset,main[0],main[1],main[2],side[0],side[1],side[2]);

    clk = 0;
    reset = 1;
    side_sensor=0;

    #20;
    reset=0;

    #300;
    side_sensor=1; //side vehicle sensor on

    #80;
    side_sensor=0; //side vehicle sensor off


#1100;
$finish;

end

endmodule



