%% day5puzzle1 - Daniel Breslan - Advent Of Code 2026
buttons = readlines("input.txt").split(" ").erase("[").erase("]").erase("->");
buttons(strlength(buttons) == 1) = "_" + buttons(strlength(buttons) == 1);
buttons = buttons.extractBefore(3);

found = false(1,10000);
done = false(1,10000);
found(1) = 1;
done(1) = 1;

found(processFunt(buttons,0)+1) = true;
ln = 0;
for idx = 1:150
    numbers = find(found & ~ done) - 1;
    if numel(numbers) == ln
        break
    end
    done(numbers + 1) = true;
    fo = processFunt(buttons,numbers);
    found(fo+1) = true;
    ln = nnz(found);
end

sum(find(found)-1)


function out = processFunt(buttons,numbers)
out = nan(numel(numbers),numel(buttons));
for nidx = 1:numel(numbers)
for idx = 1:numel(buttons)
    button = buttons(idx);
    switch button.extractBefore(2)
        case "_"
            if numbers(nidx) == 0
                out(nidx,idx) = str2double(button.extractAfter(1));
            else
                out(nidx,idx) = numbers(nidx)*10 + str2double(button.extractAfter(1));
            end
        case "*"
            out(nidx,idx) = numbers(nidx) * str2double(button.extractAfter(1));
        case "/"
            out(nidx,idx) = floor(numbers(nidx) / str2double(button.extractAfter(1)));
        case "o"
            out(nidx,idx) = str2double(dec2base(numbers(nidx),8));
        case "b"
            out(nidx,idx) = floor(numbers(nidx) / 10);
        otherwise
            int = num2str(numbers(nidx));
            int(int == char(button.extract(1))) = char(button.extract(2));
            out(nidx,idx) = str2double(int);
    end
end
end
out = unique(out);
out = out(out <= 9999);
end