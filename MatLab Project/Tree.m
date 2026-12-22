rows = 400;
cols = 400;

I = ones(rows, cols, 3);

imshow(I);
hold on;

%createCircle(200, 200, 10, 'b');
%P2(200, 100, 10, 20, 1);
P12(200, 100, 10, 20, 3);

function createCircle(centerX, centerY, r, c)
    theta = linspace(0, 2*pi, 100);
    centerX = r * cos(theta) + centerX;
    centerY = r * sin(theta)+ centerY;
    fill(centerX, centerY, c);
end

function finalY = P2(centerX, centerY, r, lineLen, version)
    y1 = centerY + r;
    y2 = y1 + lineLen;
    centerY2 = y2 + r;
    if(version == 1 || version == 3)
        createCircle(centerX, centerY, r, 'b');
    end
    line([centerX, centerX], [y1, y2], 'Color', 'black', 'LineWidth', 1.5);
    if(version == 2 || version == 3)
        createCircle(centerX, centerY2, r, 'b');
    end   
    finalY = centerY2;
end

function P5(centerX, centerY, r, lineLen, version)
    %left side
    y1 = centerY + r*2/3;
    x1 = centerX - sqrt(r^2 - (y1 - centerY)^2);
    x2 = x1 - lineLen*2;
    y2 = y1 + lineLen*2;
    fraction = r / sqrt((x1 - x2)^2 + (y1 - y2)^2);
    p2CenterX = x2 + (x2 - x1) * fraction;
    p2CenterY = y2 + (y2 - y1) * fraction;
    if(version == 1 || version == 3)
        createCircle(centerX, centerY, r, 'b');
    end
    line([x1, x2], [y1, y2], 'Color', 'black', 'LineWidth', 1.5);
    if(version == 2)
        version = 3;
    end
    P2(p2CenterX, p2CenterY, r, lineLen, version);
    %right side
    x1 = centerX + sqrt(r^2 - (y1 - centerY)^2);
    x2 = x1 + lineLen*2;
    p2CenterX = x2 + (x2 - x1) * fraction;
    p2CenterY = y2 + (y2 - y1) * fraction;
    line([x1, x2], [y1, y2], 'Color', 'black', 'LineWidth', 1.5);
    P2(p2CenterX, p2CenterY, r, lineLen, version);
end

function P12(centerX, centerY, r, lineLen, version)
    y1 = P2(centerX, centerY, r, lineLen, version) + r*2/3;
    x1 = centerX  - sqrt(r^2 - (y1 - centerY)^2);
    x2 = x1 - lineLen*2;
    y2 = y1 + lineLen*2;
    fraction = r / sqrt((x1 - x2)^2 + (y1 - y2)^2);
    p5CenterX = x2 + (x2 - x1) * fraction;
    p5CenterY = y2 + (y2 - y1) * fraction;
    line([x1, x2], [y1, y2], 'Color', 'black', 'LineWidth', 1.5);
    P5(p5CenterX, p5CenterY, r, lineLen, version);
end