##
## Convert signed coeffs to SystemVerilog LUT
##

load coeffs.txt

k = coeffs(:,1); 
a = coeffs(:,2);
b = coeffs(:,3);
c = coeffs(:,4);

K = length(k);

# coeff a:
A_I =  2;
A_F = 23;
A_W = A_I + A_F; 

# coeff b:
B_I =  3;
B_F = 16;
B_W = B_I + B_F; 

# coeff c:
C_I =  2;
C_F = 11;
C_W = C_I + C_F; 


a_q = round(a * (2^A_F));
b_q = round(b * (2^B_F));
c_q = round(c * (2^C_F));


A = zeros(K,1);
B = zeros(K,1);
C = zeros(K,1);

for i = 1:K
    if (a_q(i) < 0)
        A(i) = a_q(i) + 2^A_W;
    else
        A(i) = a_q(i);
    end
    if (b_q(i) < 0)
        B(i) = b_q(i) + 2^B_W;
    else
        B(i) = b_q(i);
    end
    if (c_q(i) < 0)
        C(i) = c_q(i) + 2^C_W;
    else
        C(i) = c_q(i);
    end
endfor


function print_lut(name, values, width)
    printf("    always_comb\n");
    printf("    unique casez (x1)\n");
    for i = 0:length(values)-1
        bin_idx = dec2bin(i,7);         
        bin_value = dec2bin(values(i+1), width);  
        printf("        7'b%s : %s = %d'sb%s;\n", bin_idx, name, width, bin_value);
    endfor
    printf("        default    :  %s = 'x;\n", name);
    printf("    endcase\n\n");
endfunction 

print_lut("a", A, A_W);
print_lut("b", B, B_W);
print_lut("c", C, C_W);

