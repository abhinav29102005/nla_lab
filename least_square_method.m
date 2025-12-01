clc
clear all
x = [2010 2012 2014 2016 2018];
y = [18 21 23 27 16];
n = input('enter no of data pts: ');
A(1,1) = n;
A(1,2) = sum(x);
A(2,1) = sum(x);
A(2,2) = sum(x.*x);
B(1,1) = sum(y);
B(2,1) = sum(x.*y);
X = inv(A) * B;
fprintf('Reg linear curve : y = %f + %f x \n', X(1), X(2));
