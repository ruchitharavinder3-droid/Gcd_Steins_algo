module gcd(m,n,clk,rst,start,done,out);
    input clk,rst;
    input [31:0] m,n;
    output reg done;
    input start;
    output reg [31:0] out;
    
    reg [31:0]M,N;
    reg [1:0]state;
    reg [31:0]shift; //for both even mul of 2
    
    parameter IDLE=2'b00,
              INIT=2'b01,
              NEXT=2'b10,
              FINISH=2'b11;
              
    always @(posedge clk or posedge rst)begin
        if(rst)begin
            M<=0;
            N<=0;
            shift<=0;
            done<=0;
            state<=IDLE;
            out<=32'b0;
        end
        else begin
            case(state)
                IDLE:begin
                    if(start)begin
                        M<=m;
                        N<=n;
                        done<=0;
                        out<=32'b0;
                        shift<=32'b0;
                        state<=INIT;
                    end
                end
                
                INIT:begin
                    if(M==0)begin
                        out<=N;
                        state<=FINISH;
                    end
                    else if(N==0)begin
                        out<=M;
                        state<=FINISH;
                    end
                    else if(~M[0] && ~N[0])begin
                        M<=M/2;
                        N<=N/2;
                        state<=NEXT;
                        shift<=shift+1;
                    end
                    else if(M[0] && ~N[0])begin
                        N<=N/2;
                        M<=M;
                        state<=NEXT;
                    end
                    else if(~M[0] && N[0])begin
                        N<=N;
                        M<=M/2;
                        state<=NEXT;
                    end
                    else state<=NEXT;                 
                end
                NEXT: begin
                    if (M == N) begin
                        out <= (M << shift);
                        state <= FINISH;
                    end
                    else begin
                        if (M > N) begin
                            M<=N;
                            N <= M - N;
                            state <= INIT;
                        end
                        else begin
                            M<=M;
                            N <= N - M;
                            state <= INIT;
                        end                  
                    end
                end       
                       
                FINISH: begin
                    done <= 1;
                    if (!start) state <= IDLE;
                end
            endcase           
        end
    end
endmodule