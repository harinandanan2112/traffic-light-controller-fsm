module traffic_light_controller(hg,hy,hr,sg,sy,sr,clk,reset,car);
input clk,reset,car;
output reg hg,hy,hr,sg,sy,sr;
parameter hw_green = 2'b00;
parameter hw_yellow = 2'b01;
parameter side_green = 2'b10;
parameter side_yellow = 2'b11;
reg [1:0]pst,nst;

always @(posedge clk or posedge reset)begin
if (reset)begin
    pst<=hw_green;
end
else begin
    pst<=nst;
end
end

always @(*)begin
case(pst)
    hw_green:
    begin
    if (car)begin
        nst=hw_yellow;
    end
    else begin
        nst=hw_green;
    end
    end
    
    hw_yellow:
    begin
    nst= side_green;
    end
    
    side_green:
    begin
    nst = side_yellow;
    end
    
    side_yellow:
    begin
    nst=hw_green;
    end
    
    default:nst =hw_green;
endcase
end

always @(*)begin
    hg=1'b0;
    hy=1'b0; 
    hr=1'b0; 
    sg=1'b0; 
    sy=1'b0; 
    sr=1'b0;
    if (pst==hw_green)begin
        hg=1'b1;
        sr=1'b1;
    end
    else if (pst==hw_yellow)begin
        hy=1'b1;
        sr=1'b1;
    end
    else if(pst==side_green)begin
        hr=1'b1;
        sg=1'b1;
    end
    else begin
        hr=1'b1;
        sy=1'b1;
    end
end
endmodule
        
    

