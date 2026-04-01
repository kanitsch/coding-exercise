// quadra.vh

`ifndef QUADRA_VH
`define QUADRA_VH

typedef logic ck_t; // clock
typedef logic rs_t; // reset
typedef logic dv_t; // data valid

// --------------------------------------------------------------------------------
// I/O precision
// --------------------------------------------------------------------------------

// x in [0,2) -> u1.23
localparam int  X_I =  1;          //         =  1
localparam int  X_F = 23;          //         = 23
localparam int  X_W = X_I + X_F;   //  1 + 23 = 24 (u1.23)

localparam int X2_I = 0;

typedef logic [X_W-1:0] x_t;  
 

// y [-2,2) -> s2.23
localparam int  Y_I =  2;          //         =  2
localparam int  Y_F = 23;          //         = 23
localparam int  Y_W = Y_I + Y_F;   //  2 + 23 = 25 (s2.23)

typedef logic signed [Y_W-1:0] y_t;

// --------------------------------------------------------------------------------
// Internal precision:
// --------------------------------------------------------------------------------

// <challenge!>
// localparam int t = X_W + 7 - 19 - 5;    // m=7, q=19, n=X_W
// localparam int truncated_X_W = X_W - t; 
// localparam int SQ_W = 2*truncated_X_W; 

// typedef logic [SQ_W-1:0] sq_t; // 

localparam int R_F = 4;

localparam int S_I = Y_I;
localparam int S_F = Y_F + R_F;  
localparam int S_W = S_I + S_F;

typedef logic signed [S_W-1:0] s_t; // sqrt(x) in s2.27

// typedef ac_fixed<SQ_W, SQ_I, false, trn, AC_WRAP> sq_fxd_t; // sq = x2 * x2
typedef logic [X_W-8:0] x2_t;   
typedef logic [6:0] x1_t;   
localparam int X2_F = 17;

localparam int SQ_I = X2_I + X2_I;
localparam int SQ_F = 34;  // 2*X2_F
localparam int SQ_W = SQ_I + SQ_F;

typedef logic [SQ_W-1:0] sq_t; // sq = x2 * x2

// Coefficients:
// a:
localparam int A_I =  2;  // <optimize>
localparam int A_F = 23;  // <optimize>
localparam int A_W = A_I + A_F;

typedef logic signed [A_W-1:0] a_t;

// b:
localparam int B_I =  3;  // <optimize>
localparam int B_F = 16;  // <optimize>
localparam int B_W = B_I + B_F;

typedef logic signed [B_W-1:0] b_t;
// c:
localparam int C_I =  2;  // <optimize>
localparam int C_F = 11;  // <optimize>
localparam int C_W = C_I + C_F;

typedef logic signed [C_W-1:0] c_t;

localparam int T0_I =  A_I;
localparam int T0_F =  S_F;
localparam int T0_W = T0_I + T0_F;

typedef logic signed [T0_W-1:0] t0_t;

localparam int T1_I =  B_I + X2_I;
localparam int T1_F =  S_F;
localparam int T1_W = T1_I + T1_F;

typedef logic signed [T1_W-1:0] t1_t;

localparam int T2_I =  C_I + SQ_I;
localparam int T2_F =  S_F;
localparam int T2_W = T2_I + T2_F;

typedef logic signed [T2_W-1:0] t2_t;

`endif
