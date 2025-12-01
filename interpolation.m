
clc
clear
n=input('number of data points');
for i=1:n
    x(i)=input('enter the value of x(i)');
    f(i)=input('enter the value of function f(i)');
end
b=input('enter the point of interpolation b');
for j=1:n
    d(1,j)=f(j);
end
for i=2:n
    for j=1:n-i+1
        d(i,j)=(d(i-1,j+1)-d(i-1,j))/(x(i-1+j)-x(j));
    end
end
sum=d(1,1);
product=1;
for i=2:n
 product=product*(b-x(i-1));
        sum=sum+d(i,1)*product;
end

fprintf('value of f(%f) is =%f',b,sum)