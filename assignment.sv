module pipeline_reg (
    input  logic clk,
    input  logic rst_n,
    input  logic in_valid,
    input  logic out_ready,
    input  logic [31:0] in_data,
    output logic in_ready,
    output logic out_valid,
    output logic [31:0] out_data
);

    logic [31:0] data_q;
    logic        valid_q;

    assign in_ready  = ~valid_q || out_ready;

    assign out_valid = valid_q;
    assign out_data  = data_q;

    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            valid_q <= 1'b0;
            data_q  <= 32'b0;
        end else begin
            
            if (in_valid && in_ready) begin
                data_q  <= in_data;
                valid_q <= 1'b1;
            end
            
            else if (out_ready && valid_q) begin
                valid_q <= 1'b0;
            end
        end
    end

endmodule
