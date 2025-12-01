clc
clear all
a = [3 1 -1; 2 5 1; 1 3 5];
b = [3; 1; 2];
n = size(a,1);
x = [1; 1; 1];
err = 1;
tol = 0.001;
xnew = x;
while err > tol
    for i = 1:n
        sm = 0;
        for j = 1:n
            if j ~= i
                sm = sm + a(i,j) * xnew(j);
            end
        end
        xnew(i) = (b(i) - sm) / a(i,i);
    end
    err = max(abs(xnew - x));
    x = xnew;
end
xnew
sm
err