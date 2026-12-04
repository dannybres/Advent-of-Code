%% day4puzzle1 - Daniel Breslan - Advent Of Code 2026
data = readlines("input.txt").join("");
clc
day4puzzle2result = 0;

lookup = dictionary(double('roygbv?'),1:7);

for idx = 1:numel(data)
    barcode = lookup(char(data(idx)));
    for sidx = 1:numel(barcode)
        elementsInMat = ceil(numel(barcode) / sidx) * sidx;
        mat = reshape([barcode repmat(7,1,elementsInMat-numel(barcode))]',sidx,[])';
        if (all((...
                mat(1:end-1,:) == mat(2:end,:)) |... % adjecent up and down match
                mat(2:end,:) == 7 |... % or down is a ?
                mat(1:end-1,:) == 7 ... % or up is a ?
                ,"all")) & ...
                all(sum(any(mat == reshape(1:7, 1, 1, []), 1), 3) <= 2 ... % less than 2 unique values in col (? pless osmething else)!
                )
            day4puzzle2result = day4puzzle2result + sidx;
            break
        end
    end
end

day4puzzle2result
