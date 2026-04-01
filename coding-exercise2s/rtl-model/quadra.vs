//
// Quadratic polynomial:  f(x) = a + b*x2 + c*(x2^2)
//

`include "quadra.vh"

module quadra
(
    input  ck_t clk,   
    input  rs_t rst_b,
    input  x_t  x,
    input dv_t dv_p0, dv_p1, dv_p2,
    output s_t  y
);


    a_t a_reg, a_reg2;
    t1_t t1;  
    t2_t t2;  
    sq_t sq, sq_reg;
    a_t a;
    b_t b, b_reg;
    c_t c,  c_reg;
    x1_t x1;
    x2_t x2, x2_s1;


    assign x1 = x[23:17];
    assign x2 = x[16:0];

    lut u_lut (
        .x1,
        .a,
        .b,
        .c
    );

    square u_square (
        .x2,
        .sq
    );

always_ff @(posedge clk) begin
    if (dv_p0) begin
        a_reg <= a;
        b_reg <= b;
        c_reg <= c;
        sq_reg <= sq;
        x2_s1 <= x2;
    end
end

always_ff @(posedge clk) begin
    if (dv_p1) begin
        t1   <= b_reg * $signed({1'b0, x2_s1});
        t2   <= c_reg * $signed({1'b0, sq_reg});
        a_reg2 <= a_reg;
    end
end


always_ff @(posedge clk) begin
    if (!rst_b) begin
        y <= '0;
    end 
    else if (dv_p2) begin
        y <= (a_reg2 <<< (S_F - A_F)) + (t1 >>> (B_F + X2_F - S_F))  + (t2 >>> (C_F + SQ_F - S_F));
    end
end
endmodule
