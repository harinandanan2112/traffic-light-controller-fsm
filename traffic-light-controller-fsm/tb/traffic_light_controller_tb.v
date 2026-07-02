module traffic_light_controller_tb;
reg clk,reset,car;
wire hg,hy,hr,sg,sy,sr;

traffic_light_controller dut(hg,hy,hr,sg,sy,sr,clk,reset,car);

always #5 clk=~clk;
initial begin
$monitor("clk=%b reset=%b car=%b pst=%b nst=%b hg=%b hy=%b hr=%b sg=%b sy=%b sr=%b",clk,reset,car,dut.pst,dut.nst,hg,hy,hr,sg,sy,sr);
clk=0;
reset=1;
car=0;#10;
reset=0;
car=1;#10;
car=0;
#30;
$stop;
end
endmodule