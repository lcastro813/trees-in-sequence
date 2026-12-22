%Version with color, 985 nodes, different line lengths
%multiple trees
rows = 13000;
cols = 18000;

bg = .13;
I = bg * ones(rows, cols, 3);
imshow(I);
hold on;

%rotates
axis image
axis off
set(gca, 'YDir', 'normal');

lineLen = 26;
circleRadius = 70;

%first tree
x = 440;
tree = struct('x', {}, 'y', {}, 'children', {});
tree(1) = struct('x', x, 'y', 100, 'children', []);
tree = P5(x, 100, lineLen, 1, tree);
numNodes = 5;
colors = hsv(numNodes);
drawTree(1, tree, circleRadius, colors);
drawAllCircles(1, tree, circleRadius, colors);

%second tree
x = 1550;
tree2 = struct('x', {}, 'y', {}, 'children', {});
tree2(1) = struct('x', x, 'y', 100, 'children', []);
tree2 = P12(x, 100, lineLen, 1, tree2);
numNodes = 12;
colors = hsv(numNodes);
drawTree(1, tree2, circleRadius, colors);
drawAllCircles(1, tree2, circleRadius, colors);

%third tree
%x = 3900;
%tree3 = struct('x', {}, 'y', {}, 'children', {});
%tree3(1) = struct('x', x, 'y', 100, 'children', []);
%tree3 = P12(x, 100, lineLen, 1, tree3);
%numNodes = 12;
%colors = hsv(numNodes);
%drawTree(1, tree3, circleRadius, colors);
%drawAllCircles(1, tree3, circleRadius, colors);

%fourth tree
%x = 7000;
%tree4 = struct('x', {}, 'y', {}, 'children', {});
%tree4(1) = struct('x', x, 'y', 100, 'children', []);
%tree4 = P70(x, 100, lineLen, 1, tree4);
%numNodes = 70;
%colors = hsv(numNodes);
%drawTree(1, tree4, circleRadius, colors);
%drawAllCircles(1, tree4, circleRadius, colors);


%fifth tree
%x = 12500;
%tree5 = struct('x', {}, 'y', {}, 'children', {});
%tree5(1) = struct('x', x, 'y', 100, 'children', []);
%tree5 = P169(x, 100, lineLen, 1, tree5);
%numNodes = 169;
%colors = hsv(numNodes);
%drawTree(1, tree5, circleRadius, colors);
%drawAllCircles(1, tree5, circleRadius, colors);


%sixth tree, last tree
x = 10000;
tree6 = struct('x', {}, 'y', {}, 'children', {});
tree6(1) = struct('x', x, 'y', 300, 'children', []);
tree6 = P985(x, 100, lineLen, 1, tree6);
numNodes = 985;
colors = hsv(numNodes);
drawTree(1, tree6, circleRadius, colors);
drawAllCircles(1, tree6, circleRadius, colors);

function tree = P5(x1, y1, lineLen, nodeNum, tree)
    %rand number set up
    r = 10 + (20-10).*rand();
    ry = 10 + (20-10).*rand();
    
    %left side
    x2 = x1 - lineLen*r;
    y2 = y1 + lineLen*10;
    tree(end+1) = struct('x', x2, 'y', y2, 'children', []);
    firstChildIndex = length(tree);
    tree(nodeNum).children(end+1) = firstChildIndex;
    %lengths of lines going straight down or up once flipped
    finalY = y2 + lineLen*ry; 
    tree(end+1) = struct('x', x2, 'y', finalY, 'children', []);
    secondChildIndex = length(tree);
    tree(firstChildIndex).children(end+1) = secondChildIndex;
    
    %right side
    x2 = x1 + lineLen*r;
    tree(end+1) = struct('x', x2, 'y', y2, 'children', []);
    firstChildIndex = length(tree);
    tree(nodeNum).children(end+1) = firstChildIndex;
    tree(end+1) = struct('x', x2, 'y', finalY, 'children', []);
    secondChildIndex = length(tree);
    tree(firstChildIndex).children(end+1) = secondChildIndex;
end

function tree = P12(x1, y1, lineLen, nodeNum, tree)
    %rand number set up
    r = 8 + (35-8).*rand();
    rx = 25 + (35-25).*rand();

    y2 = y1 + lineLen*r;
    tree(end+1) = struct('x', x1, 'y', y2, 'children', []); 
    firstChildIndex = length(tree);
    tree(nodeNum).children(end+1) = firstChildIndex;
    nodeNum = nodeNum + 1; 
    newLen = lineLen * 0.8;

    %left side
    x2 = x1 - newLen*rx;
    y2 = y2 + newLen*30;
    tree(end+1) = struct('x', x2, 'y', y2, 'children', []);
    firstChildIndex = length(tree);
    tree(nodeNum).children(end+1) = firstChildIndex;
    tree = P5(x2, y2, newLen+5, firstChildIndex, tree);

    %new rand number
    r = 8 + (35-8).*rand();
    rx = 15 + (35-15).*rand();

    %right side
    x2 = x1 + newLen*rx;
    tree(end+1) = struct('x', x2, 'y', y2, 'children', []);
    firstChildIndex = length(tree);
    tree(nodeNum).children(end+1) = firstChildIndex;
    tree = P5(x2, y2, newLen+5, firstChildIndex, tree);
end

function tree = P29(x1, y1, lineLen, nodeNum, tree)
    %rand number set up
    %randBtwnTrees = 75 + (90-75).*rand();
    randBtwnTrees = 75;
    randBtwnTreesY = 45 + (70-45).*rand();

    tree = P5(x1, y1, lineLen, nodeNum, tree);
    newLen = lineLen;

    %left side
    x2 = tree(nodeNum+2).x - newLen - randBtwnTrees;
    y2 = tree(nodeNum+2).y + newLen + randBtwnTreesY;
    tree(end+1) = struct('x', x2, 'y', y2, 'children', []);
    firstChildIndex = length(tree);
    tree(nodeNum+2).children(end+1) = firstChildIndex;
    tree = P12(x2, y2, newLen, firstChildIndex, tree);

    %right side
    x2 = tree(nodeNum+4).x + newLen + randBtwnTrees;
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
    y2 = tree(nodeNum+11).y + newLen*5;
    tree(end+1) = struct('x', x2, 'y', y2, 'children', []);
    firstChildIndex = length(tree);
    tree(nodeNum+11).children(end+1) = firstChildIndex;
    tree = P29(x2, y2, newLen, firstChildIndex, tree);
end

function tree = P169 (x1, y1, lineLen, nodeNum, tree)
    tree = P29(x1, y1, lineLen, nodeNum, tree);
     newLen = lineLen * 0.8;

    %left side
    x2 = tree(nodeNum+9).x - newLen*17;
    y2 = tree(nodeNum+9).y + newLen*6;
    tree(end+1) = struct('x', x2, 'y', y2, 'children', []);
    firstChildIndex = length(tree);
    tree(nodeNum+9).children(end+1) = firstChildIndex;
    tree = P70(x2, y2, newLen, firstChildIndex, tree);

    %right side
    x2 = tree(nodeNum+28).x + newLen*17;
    y2 = tree(nodeNum+28).y + newLen*6;
    tree(end+1) = struct('x', x2, 'y', y2, 'children', []);
    firstChildIndex = length(tree);
    tree(nodeNum+28).children(end+1) = firstChildIndex;
    tree = P70(x2, y2, newLen, firstChildIndex, tree);
end

function tree = P408 (x1, y1, lineLen, nodeNum, tree)
    tree = P70(x1, y1, lineLen, nodeNum, tree);
    newLen = lineLen * 0.9;

    %left side
    x2 = tree(nodeNum+21).x - newLen*28;
    y2 = tree(nodeNum+21).y + newLen*10;
    tree(end+1) = struct('x', x2, 'y', y2, 'children', []);
    firstChildIndex = length(tree);
    tree(nodeNum+21).children(end+1) = firstChildIndex;
    tree = P169(x2, y2, newLen, firstChildIndex, tree);

    %right side
    x2 = tree(nodeNum+69).x + newLen*28;
    y2 = tree(nodeNum+69).y + newLen*10;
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
    %rand number set up
    r = 20 + (30-20).*rand();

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
    addedYLen = 0;
    x1 = tree(nodeIndex).x;
    y1 = tree(nodeIndex).y;
    for i = 1:length(tree(nodeIndex).children)
        currentIndex = tree(nodeIndex).children(i);
        x2 = tree(currentIndex).x;
        y2 = tree(currentIndex).y + addedYLen;
        line([x1, x2], [y1, y2], 'Color', 'white', 'LineWidth', 1);
        drawTree(currentIndex, tree, circleRadius, colors);
    end
end

%to get circles to appear over lines 
    %uncomment drawCircle
    %comment the drawAllCircles at the top