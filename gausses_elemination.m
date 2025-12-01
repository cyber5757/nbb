clc 
clear all;
a=[1,1,1,1;4,3,-1,6;3,5,3,4];
n=size(a,1);
l=eye(n);
for j=1:n-1
    for i=j+1:n
        l(i,j)=a(i,j)/a(j,j);
        a(i,:)=a(i,:)-l(i,j)*a(j,:);
    end
end
x(n)=a(n,n+1)/a(n,n);
for i=n-1:-1:1
    sum=0
    for j=i+1:n
        sum=sum+a(i,j)*x(j);
    end
    x(i)=(a(i,n+1)-sum)/a(i,i);
end
x