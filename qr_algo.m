clc
clear all
a = [1 2 3;4 5 6;7 8 9];
n = size(a,1);
oldev = zeros(n,1);
err = 1;
tol = 0.001;
while err > tol
    v = a(:,1);
    e(:,1) = v/norm(v);
    for i = 2:n
        v = a(:,i);
        for j = 1:i-1
            v = v - ((a(:,i))'*e(:,j)) * e(:,j);
        end
        e(:,i) = v/norm(v);
    end
    Q = e;
    R = zeros(n);
    for i=1:n
        for j = i:n
            R(i,j) = (a(:,j)')*e(:,i);
        end 
    end
    a = R*Q;
    ev = diag(a);
    err = max(abs(ev - oldev));
    oldev = ev;
end 
ev