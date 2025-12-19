module thread_schedular #(
    parameter DEPTH = 8,
    parameter ADDR_WIDTH = $clog2(DEPTH)
)(
    input logic clk,
    input logic rst,

    input logic [DEPTH-1:0] ready,
    input logic [DEPTH-1:0] stalled,
    input logic [DEPTH-1:0] active,

    output logic found,
    output logic [ADDR_WIDTH-1:0] wrap_id
);

    logic [ADDR_WIDTH-1:0] last_scheduled_wrap;

    logic [DEPTH-1:0] enable;

    

    always_comb begin 

        found = 1'b0;
        wrap_id = '0;
        enable = '0;

        for(int i = 0; i < DEPTH; i++)begin
            enable[i] = ready[i] && active[i] && !stalled[i];
        end

        for(int i = 1; i <= DEPTH; i++)begin
            
            int idx;
            idx = (last_scheduled_wrap + i) % DEPTH;

            if(!found && enable[idx])begin
                found = 1'b1;
                wrap_id = idx[ADDR_WIDTH-1:0];
            end
        
        end
        
    end


    always_ff @(posedge clk or posedge rst) begin
        if(rst)begin
            last_scheduled_wrap <= '0;
        end
        else if(found) begin
            last_scheduled_wrap <= wrap_id;
        end
    end

endmodule