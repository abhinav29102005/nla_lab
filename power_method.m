clc
clear all
a = [2 3 4; 1 2 5; 3 4 6];
n = size(a,1);
x = [1; 1; 1];
oldev = 0;
tol = 0.001;
err = 1;
while err > tol
    y = a * x;
    [mx, index] = max(abs(y));
    evalue = y(index);
    x = (1/evalue) * y;
    err = abs(evalue - oldev);
    oldev = evalue;
end
evalue
x
