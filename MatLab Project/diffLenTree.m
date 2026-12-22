%Version with color, 985 nodes, flipped tree
rows = 1450;
cols = 2550;

bg = .13;
I = bg * ones(rows, cols, 3);
imshow(I);
hold on;

tree = struct('x', {}, 'y', {}, 'children', {});
tree(1) = struct('x', 1275, 'y', 50, 'children', []);
tree = P169(1275, 50, 15, 1, tree);

numNodes = 169;
colors = hsv(numNodes);
circleRadius = 10;

%tree = P5(100, 100, 10, 1, tree);
%tree = P12(100, 100, 3, 1, tree);

%rotates
axis image
axis off
set(gca, 'YDir', 'normal');

drawTree(1, tree, circleRadius, colors);
drawAllCircles(1, tree, circleRadius, colors)

function tree = P5(x1, y1, lineLen, nodeNum, tree)
    %left side
    x2 = x1 - lineLen*4;
    y2 = y1 + lineLen*4;
    tree(end+1) = struct('x', x2, 'y', y2, 'children', []);
    firstChildIndex = length(tree);
    tree(nodeNum).children(end+1) = firstChildIndex;
    finalY = y2 + lineLen*7*.8;%lengths of lines going straight down
    tree(end+1) = struct('x', x2, 'y', finalY, 'children', []);
    secondChildIndex = length(tree);
    tree(firstChildIndex).children(end+1) = secondChildIndex;
    
    %right side
    x2 = x1 + lineLen*4;
    tree(end+1) = struct('x', x2, 'y', y2, 'children', []);
    firstChildIndex = length(tree);
    tree(nodeNum).children(end+1) = firstChildIndex;
    tree(end+1) = struct('x', x2, 'y', finalY, 'children', []);
    secondChildIndex = length(tree);
    tree(firstChildIndex).children(end+1) = secondChildIndex;
end

function tree = P12(x1, y1, lineLen, nodeNum, tree)
    y2 = y1 + lineLen*5;
    tree(end+1) = struct('x', x1, 'y', y2, 'children', []); 
    firstChildIndex = length(tree);
    tree(nodeNum).children(end+1) = firstChildIndex;
    nodeNum = nodeNum + 1; 
    newLen = lineLen * 0.8;

    %left side
    x2 = x1 - newLen*7;
    y2 = y2 + newLen*2;
    tree(end+1) = struct('x', x2, 'y', y2, 'children', []);
    firstChildIndex = length(tree);
    tree(nodeNum).children(end+1) = firstChildIndex;
    tree = P5(x2, y2, newLen, firstChildIndex, tree);

    %right side
    x2 = x1 + newLen*7;
    tree(end+1) = struct('x', x2, 'y', y2, 'children', []);
    firstChildIndex = length(tree);
    tree(nodeNum).children(end+1) = firstChildIndex;
    tree = P5(x2, y2, newLen, firstChildIndex, tree);
end

function tree = P29(x1, y1, lineLen, nodeNum, tree)
    tree = P5(x1, y1, lineLen, nodeNum, tree);
     newLen = lineLen * 0.8;

    %left side
    x2 = tree(nodeNum+2).x - newLen*6;
    y2 = tree(nodeNum+2).y + newLen*3;
    tree(end+1) = struct('x', x2, 'y', y2, 'children', []);
    firstChildIndex = length(tree);
    tree(nodeNum+2).children(end+1) = firstChildIndex;
    tree = P12(x2, y2, newLen, firstChildIndex, tree);

    %right side
    x2 = tree(nodeNum+4).x + newLen*6;
    tree(end+1) = struct('x', x2, 'y', y2, 'children', []);
    firstChildIndex = length(tree);
    tree(nodeNum+4).children(end+1) = firstChildIndex;
    tree = P12(x2, y2, newLen, firstChildIndex, tree);
end

function tree = P70(x1, y1, lineLen, nodeNum, tree)
    tree = P12(x1, y1, lineLen, nodeNum, tree);
    newLen = lineLen * 0.8;

    %left side
    x2 = tree(nodeNum+4).x - newLen*7.5;
    y2 = tree(nodeNum+4).y + newLen*5;
    tree(end+1) = struct('x', x2, 'y', y2, 'children', []);
    firstChildIndex = length(tree);
    tree(nodeNum+4).children(end+1) = firstChildIndex;
    tree = P29(x2, y2, newLen, firstChildIndex, tree);

    %right side
    x2 = tree(nodeNum+11).x + newLen*7.5;
    tree(end+1) = struct('x', x2, 'y', y2, 'children', []);
    firstChildIndex = length(tree);
    tree(nodeNum+11).children(end+1) = firstChildIndex;
    tree = P29(x2, y2, newLen, firstChildIndex, tree);
end

function tree = P169 (x1, y1, lineLen, nodeNum, tree)
    tree = P29(x1, y1, lineLen, nodeNum, tree);
     newLen = lineLen * 0.8;

    %left side
    x2 = tree(nodeNum+9).x - newLen*14;
    y2 = tree(nodeNum+9).y + newLen*5;
    tree(end+1) = struct('x', x2, 'y', y2, 'children', []);
    firstChildIndex = length(tree);
    tree(nodeNum+9).children(end+1) = firstChildIndex;
    tree = P70(x2, y2, newLen, firstChildIndex, tree);

    %right side
    x2 = tree(nodeNum+28).x + newLen*14;
    tree(end+1) = struct('x', x2, 'y', y2, 'children', []);
    firstChildIndex = length(tree);
    tree(nodeNum+28).children(end+1) = firstChildIndex;
    tree = P70(x2, y2, newLen, firstChildIndex, tree);
end

function tree = P408 (x1, y1, lineLen, nodeNum, tree)
    tree = P70(x1, y1, lineLen, nodeNum, tree);
    newLen = lineLen * 0.8;

    %left side
    x2 = tree(nodeNum+21).x - newLen*21;
    y2 = tree(nodeNum+21).y + newLen*10;
    tree(end+1) = struct('x', x2, 'y', y2, 'children', []);
    firstChildIndex = length(tree);
    tree(nodeNum+21).children(end+1) = firstChildIndex;
    tree = P169(x2, y2, newLen, firstChildIndex, tree);

    %right side
    x2 = tree(nodeNum+69).x + newLen*21;
    tree(end+1) = struct('x', x2, 'y', y2, 'children', []);
    firstChildIndex = length(tree);
    tree(nodeNum+69).children(end+1) = firstChildIndex;
    tree = P169(x2, y2, newLen, firstChildIndex, tree);
end

function tree = P985(x1, y1, lineLen, nodeNum, tree)
    tree = P169(x1, y1, lineLen, nodeNum, tree);
    newLen = lineLen*0.8;

    %left side
    x2 = tree(nodeNum+9).x - newLen*14;
    y2 = tree(nodeNum+9).y + newLen*5;
    tree(end+1) = struct('x', x2, 'y', y2, 'children', []);
    firstChildIndex = length(tree);
    tree(nodeNum+9).children(end+1) = firstChildIndex;
    tree = P408(x2, y2, newLen, firstChildIndex, tree);

    %right side
    x2 = tree(nodeNum+28).x + newLen*14;
    tree(end+1) = struct('x', x2, 'y', y2, 'children', []);
    firstChildIndex = length(tree);
    tree(nodeNum+28).children(end+1) = firstChildIndex;
    tree = P408(x2, y2, newLen, firstChildIndex, tree);
end

function drawCircle(x, y, circleRadius, color)
    theta = linspace(0, 2*pi, 30);
    xc = x + circleRadius*cos(theta);
    yc = y + circleRadius*sin(theta);
    fill(xc, yc, color, 'EdgeColor', 'none');
end

function drawAllCircles(nodeIndex, tree, circleRadius, colors)
    x = tree(nodeIndex).x;
    y = tree(nodeIndex).y;
    drawCircle(x, y, circleRadius, colors(nodeIndex, :));
    for i = 1:length(tree(nodeIndex).children)
        currentIndex = tree(nodeIndex).children(i);
        drawAllCircles(currentIndex, tree, circleRadius, colors);
    end
end

function drawTree(nodeIndex, tree, circleRadius, colors)
    x1 = tree(nodeIndex).x;
    y1 = tree(nodeIndex).y;
    %drawCircle(x1, y1, circleRadius, colors(nodeIndex, :));
    for i = 1:length(tree(nodeIndex).children)
        currentIndex = tree(nodeIndex).children(i);
        x2 = tree(currentIndex).x;
        y2 = tree(currentIndex).y;
        line([x1, x2], [y1, y2], 'Color', 'white', 'LineWidth', 1.5);
        drawTree(currentIndex, tree, circleRadius, colors);
    end
end

%to get circles to appear over lines 
    %uncomment drawCircle
    %comment the drawAllCircles at the top