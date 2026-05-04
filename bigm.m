































































clc
clear

M = 1e5;   



c = [1 1 0 0 -M -M];  


A = [1 1 -1 0 1 0;   
    1 3  0 0 0 1];   

b = [2;3];

m = size(A,1);
n = size(A,2);

bv_index = [5 6];   

Y = [A b];

for s = 1:50

    cb = c(bv_index);
    xb = Y(:,end);
    z = cb * xb;

    zjcj = cb * Y(:,1:n) - c;

    Table = [zjcj z; Y];

    if all(zjcj >= 0)
        disp('Optimal Solution:')

        x_full = zeros(n,1);
        x_full(bv_index) = xb;

        disp(x_full)
        disp('Optimal Value:')
        disp(z)
        break
    else
        [~, EV] = min(zjcj);  

        if all(Y(:,EV) <= 0)
            disp('Unbounded solution')
            break
        end

        ratio = inf(m,1);
        for j = 1:m
            if Y(j,EV) > 0
                ratio(j) = xb(j)/Y(j,EV);
            end
        end

        [~, LV] = min(ratio); 
        bv_index(LV) = EV;
    end

    
    pivot = Y(LV,EV);
    Y(LV,:) = Y(LV,:) / pivot;

    for i = 1:m
        if i ~= LV
            Y(i,:) = Y(i,:) - Y(i,EV)*Y(LV,:);
        end
    end
end