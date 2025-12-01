clc
clear all
f = @(x) 1/(1+x);
a = input('enter lower limit : ');
b = input('enter upper limit : ');
m = input('enter no of subintervals : ');
h = (b-a)/m;
for i = 1:m+1
    x(i) = a + (i-1)*h;
end
sm = 0;
for i = 1:m/2
    sm = sm + f(x(2*i-1)) + 4*f(x(2*i)) + f(x(2*i+1));
end
am = sm*(h/3)
