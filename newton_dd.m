clc
clear all
n = input ('Enter number of data points');
x = [-2;-1;0;1];
f = [-15;-1;1;-3];
b = input ('Enter point of interpolation');
for i = 1:n
    d(1,i) = f(i);
end
for i = 1:n-1
    for j = 1:n-i
        d(i+1,j) = (d(i,j+1)-d(i,j))/(x(i+j)-x(j));
    end
end
sm = d(1,1);
p = 1;
for i = 1:n-1
    p = p* (b-x(i));
    sm = sm + d(i+1,1) * p;
end
sm