clc
clear all
A=[27 6,-1;6 15 2;1 1 54];
B=[85;72;110];
x=[0;0;0];
max_error=.00001;
n=size(A,1);
error=inf;
itr=0;
while all(error>max_error)
    x_old=x;
    for i=1:n
        sum=0;
        for j=1:i-1
            sum=sum+A(i,j)*x(j);
        end
        for j=i+1:n
            sum=sum+A(i,j)*x_old(j);
        end
        x(i)=((B(i)-sum)/A(i,i));
    end
    itr=itr+1;
    error=abs(x_old-x);
end
x
itr