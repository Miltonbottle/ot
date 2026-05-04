































































clc
clear all 
cost=[11 13 17 14; 16 18 14 10; 21 24 13 10 ];
supply=[10 5 9];
demaand=[8 7 15 4];
[m n]=size(cost);
S=sum(supply);
D=sum(demaand);
if(S==D)
    disp("problem balanced")
elseif(S<D)
    cost(end+1,:)=zeros(1,n);
    supply(end+1)=D-S;
else
    cost(:,end+1)=zeros(m,1);
    demaand(end+1)=S-D;
end
disp("balanced")
Table=[cost supply';demaand sum(supply)];
[m n ]=size(cost);
x=zeros(m,n);
Icosy=cost;
while(any(supply~=0)||any(demaand~=0))
    mincost=min(cost(:));
    [r c]=find(cost==mincost);
    y=min(supply(r),demaand(c));
    [aloc index]=max(y);
    rr=r(index);
    cc=c(index);
    x(rr, cc)=aloc;
    cost(rr, cc)=inf;
    supply(rr) = supply(rr) - aloc;
    demaand(cc) = demaand(cc) - aloc;
end
disp("allocation")
disp(x)
cost_ec=x.*Icosy;
totalcost=sum(cost_ec(:));
disp(totalcost)


