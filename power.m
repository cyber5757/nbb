clc 
clear all
x0=[1;-1;2];
A=[2 1 1;1 2 1;1 1 2];
tol=10^-3;
n=100;
y=A*x0;
m1=max(y);
i=0;
while (i<=n)
    i=i+1;
    x=(1/m1).*y;
    y=A*x;
    m2=max(y)
    if abs(m2 - m1) < tol
        m2
        break;
    end
    m1 = m2;
end

x
