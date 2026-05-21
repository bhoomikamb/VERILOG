module digital_clock(
    input clk,
    input reset,
    output reg[5:0]sec,
    output reg[5:0]min,
    output reg[4:0]hour
);
    reg[25:0]count;
    always @(posedge clk or posedge reset)
    begin
        if(reset)
        begin
            count <=0;
            sec <=0;
            min <=0;
            hour <=0;
        end
        else
        begin
            if(count==5)
            begin
                count <=0;
                if(sec==59)
                begin
                    sec <=0;
                    if(min==59)
                    begin
                        min<=0;
                        if(hour==23)
                           hour<=0;
                        else
                           hour<=hour+1;
                    end
                    else
                    begin
                        min<=min+1;
                    end
                end
                else
                begin
                        sec<=sec+1;
                    end
                end
                else
                begin
                        count<=count+1;
                end
            end
        end
endmodule
module test;
reg clk;
reg reset;
wire[5:0]sec;
wire[5:0]min;
wire[4:0]hour;
digital_clock uut(
    .clk(clk),
    .reset(reset),
    .sec(sec),
    .min(min),
    .hour(hour)
);
always #5 clk=~clk;
initial begin
    clk=0;
    reset=1;
    #10;
    reset=0;
    $dumpfile("Digital_code.vcd");
    $dumpvars(0,test);
    $monitor("Time=%ot Hour=%0d Min=%0d Sec=%0d",$time,hour,min,sec);
    #500 $finish;
end
endmodule