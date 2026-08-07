module traffic_light_controller(
    input clk,
    input reset,
    output reg [1:0] roadA,
    output reg [1:0] roadB
);

parameter GREEN = 2'b00;
parameter YELLOW = 2'b01;
parameter RED = 2'b10;

reg [1:0] state;
reg [3:0] timer;

parameter S0 = 2'd0;
parameter S1 = 2'd1;
parameter S2 = 2'd2;
parameter S3 = 2'd3;

always @(posedge clk or posedge reset)
begin
    if(reset)
    begin
        state <= S0;
        timer <= 0;
    end
    else
    begin
        timer <= timer + 1;

        case(state)

        S0:
            if(timer==5)
            begin
                state<=S1;
                timer<=0;
            end

        S1:
            if(timer==2)
            begin
                state<=S2;
                timer<=0;
            end

        S2:
            if(timer==5)
            begin
                state<=S3;
                timer<=0;
            end

        S3:
            if(timer==2)
            begin
                state<=S0;
                timer<=0;
            end

        endcase
    end
end

always @(*)
begin
case(state)

S0:
begin
roadA=GREEN;
roadB=RED;
end

S1:
begin
roadA=YELLOW;
roadB=RED;
end

S2:
begin
roadA=RED;
roadB=GREEN;
end

S3:
begin
roadA=RED;
roadB=YELLOW;
end

endcase
end

endmodule