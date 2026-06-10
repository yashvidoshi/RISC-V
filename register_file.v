module register_file(A1, A2, A3, WD3, WE3, clk, rst, RD1, RD2);
    input clk, rst;
    input [4:0] A1, A2, A3;
    input [31:0] WD3;
    input WE3;

    output [31:0] RD1, RD2;
    
    //creation of memory
    reg [31:0] register [31:0];

    //read functionality
    assign RD1=(!rst) ? 32'h00000000 : register[A1];
    assign RD2=(!rst) ? 32'h00000000 : register[A2];

    //write functionality
    always @(posedge clk) begin
        if(WE3) begin
            register[A3]<=WD3;
        end
    end

    initial begin
        register[5]=32'h00000005;
        register[6]=32'h00000004;
        
    end
    
endmodule