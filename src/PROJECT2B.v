module PROJECT2B (
    input clk,
    input reset,
    input data_in,
    input shift_btn,
    output reg [7:0] Q
);
    reg btn_prev;

    always @(posedge clk) begin
        if (reset) begin
            Q <= 8'b00000000;
            btn_prev <= 1'b0;
        end else begin
            if (shift_btn && !btn_prev)
                Q <= {Q[6:0], data_in};
            btn_prev <= shift_btn;
        end
    end
endmodule
