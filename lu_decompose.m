clc
clear all
a = [3 2 -1; 1 -3 2; 2 -1 4];
b = [1;2;3];
n = size(a,1);
L = eye(n);
for k = 1:n-1
    for i = k+1:n
        m = a(i,k)/a(k,k);
        L(i,k) = m;
        a(i,:) = a(i,:) - m*a(k,:);
    end
end
U = a;
y = zeros(n,1);
y(1) = b(1);
for i = 2:n
    sm = 0;
    for j = 1:i-1
        sm = sm + L(i,j)*y(j);
    end
    y(i) = b(i) - sm;
end
x = zeros(n,1);
x(n) = y(n)/U(n,n);
for i = n-1:-1:1
    sm = 0;
    for j = i+1:n
        sm = sm + U(i,j)*x(j);
    end
    x(i) = (y(i) - sm)/U(i,i);
end
x
