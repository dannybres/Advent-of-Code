%% day7puzzle2 - Daniel Breslan - Advent Of Code 2026
data = readlines("input.txt");

names = regexp(data, "[A-Z]+", "match");
n = [];
for idx = 1:numel(names)
    n = [n names{idx}];
end
n = unique(n);
M = zeros(numel(data), numel(n));
r = zeros(numel(data), 2);

for idx = 1:numel(data)
    ins = data(idx);
    if ins.contains("from")
        ins = ins.split([" " ","]);
        M(idx,n == ins(1)) = 1;
        M(idx,n == ins(end)) = -1;
        r(idx,:) = double(ins(3:4))';
    elseif ins.contains("between")
        ins = ins.split([" " ","]);
        M(idx,n == ins(1)) = -2;
        M(idx,n == ins(end-2)) = 1;
        M(idx,n == ins(end)) = 1;
    else
        ins = ins.split([" " ","]);
        M(idx,n == ins(1)) = 1;
        r(idx,:) = ins(end-1:end).double()';
    end
end

p = M \ r;
shovel = string(round(p(n == "SHOVEL", :))).join(",")
x      = string(round(p(n == "X", :))).join(",")