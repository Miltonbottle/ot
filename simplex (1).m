


























































clc
clear;
c=[1 2 3 0 0];
A=[ 1 2 0 1 0; 3 0 4 0 1];
b=[20;30];
m=size(A,1);
n=size(A,2);
bv_index=n-m+1:n;
Y=[A b];

for s=1:50
    cb=c(bv_index);
    xb=Y(:,end);
    z=cb*xb;
    zjcj=cb*Y(:,1:n)-c;
    Table=[zjcj z;Y];
    if all(zjcj>=0)
        disp(xb)
        disp(z)
        break
    else
        [a EV]=min(zjcj);
        if(Y(:,EV)<=0)
            disp('unbounded sol')
            break
        else
        
            for j=1:m
                if(Y(j,EV)>0)
                    ratio(j)=xb(j)/Y(j,EV);
                else
                    ratio(j)=inf;
                end
            end
        end
        [k LV]=min(ratio);
        bv_index(LV)=EV;
    end
    pivot=Y(LV,EV);
    Y(LV,:)=Y(LV,:)/pivot;
    for i=1:m
        if(i~=LV)
            Y(i,:)=Y(i,:)-Y(i,EV)*Y(LV,:);
        end
    end
end


