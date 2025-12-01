clc
clear all;
x=[-2,0,2,4];
y=[17.5,42.7,102,139.5];
n=4;
sum1=0;
sum2=0;
sum3=0;
sum4=0;
 for i=1:n
     sum1=sum1+x(i);
     sum2=sum2+y(i);
     sum3=sum3+(x(i)*y(i));
     sum4=sum4+(x(i)*x(i));
 end
 syms a;
 syms b;
 A=[n,sum1;sum1,sum4];
 x=[a,b];
 B=[sum2,sum3];
 AX=B;
 sum2=(n*a)+(sum1*b);
 sum3=(a*sum1)+(sum4*b);
 x=inv(a)