rows = 400;
cols = 400;

I = ones(rows, cols, 3);

imshow(I);
hold on;

%P5(200, 100, 20);
P12(200, 100, 20);

function P5(x1, y1, lineLen)
    %left side
    x2 = x1 - lineLen*2;
    y2 = y1 + lineLen*2;
    line([x1, x2], [y1, y2], 'Color', 'black', 'LineWidth', 1.5);
    finalY = y2 + lineLen;
    line([x2, x2], [y2, finalY], 'Color', 'black', 'LineWidth', 1.5);

    %right side
    x2 = x1 + lineLen*2;
    line([x1, x2], [y1, y2], 'Color', 'black', 'LineWidth', 1.5);
    line([x2, x2], [y2, finalY], 'Color', 'black', 'LineWidth', 1.5);
end

function P12(x1, y1, lineLen)
    y2 = y1 + lineLen;
    line([x1, x1], [y1, y2], 'Color', 'black', 'LineWidth', 1.5);
    
    %left side
    x3 = x1 - lineLen*2.5;
    y3 = y1 + lineLen*2;
    line([x1, x3], [y2, y3], 'Color', 'black', 'LineWidth', 1.5);
    P5(x3, y3, lineLen);

    %right side
    x3 = x1 + lineLen*2.5;
    y3 = y1 + lineLen*2;
    line([x1, x3], [y2, y3], 'Color', 'black', 'LineWidth', 1.5);
    P5(x3, y3, lineLen);
end

%function P29(x1, y1, lineLen)
%    y2 = P5(x1, y1, lineLen);
% end