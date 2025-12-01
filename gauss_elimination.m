clc
clear all
a = [3 2 1; 1 -3 2; 2 -1 4];
b = [1; 2; 3];
n = size(a,1);
for k = 1:n-1
    for i = k+1:n
        l(i,k) = a(i,k) / a(k,k);
        a(i,:) = a(i,:) - a(k,:) * l(i,k);
        b(i) = b(i) - l(i,k) * b(k);
    end
end
x(n) = b(n) / a(n,n);
for i = n-1:-1:1
    sm = 0;
    for j = i+1:n
        sm = sm + a(i,j) * x(j);
    end
    x(i) = (b(i) - sm) / a(i,i);
end
x
