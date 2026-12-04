% day3puzzle1 - Daniel Breslan - Advent Of Code 2026
profile("on")
data = char(readlines("input.txt")) == '#';
nr = size(data,1);

[r,c] = find(data);

[~,idx] = sort(r);

coord = [r(idx) c(idx)];
clc
ans = 0;
for idx = unique(r)'
    sub = coord(coord(:,1) == idx,:);
    for sidx = 1:height(sub)
        for ssidx = (sidx+1):height(sub)
            squ = ([sub(sidx,:)
                sub(ssidx,:)
                sub(sidx,1) + sub(ssidx,2) - sub(sidx,2)  sub(sidx,2)
                sub(sidx,1) + sub(ssidx,2) - sub(sidx,2)  sub(ssidx,2)]);
            if squ(3,1) > nr
                break   % later ssidx only make the square bigger
            end
            if all(data(squ(:,1) + (squ(:,2)-1)*nr))
                ans = ans + 1;
            end
        end
    end
end
ans

profile viewer
day3puzzle1result = 0;
