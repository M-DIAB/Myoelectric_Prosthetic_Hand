
[m,n]=size(ph2);
for r=1:m
    q=ph2(r,:);
    ma=max(q);
    for i=1:n
        if(ph2(r,i)==ma)
            ph2(r,i)=1;
        else
            ph2(r,i)=0;
        end
    end
end
