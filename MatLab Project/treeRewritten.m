%Current state: errors not sure if it was every completed

%Version with color, 408 nodes, flipped tree
%lines that can be adjusted

rows = 100;
cols = 200;

I = ones(rows, cols, 3);
imshow(I);
hold on;

tree = struct('x', {}, "y", {}, 'children', {});
%starting node
tree(1) = struct('x', 50, 'y', 50, 'children', []);

theta = -pi/2;

tree = P12(tree(1).x, tree(1).y, 10, 1, tree, theta);

numNodes = length(tree);
colors = hsv(numNodes);
circleRadius = 1;

drawTree(1, tree, circleRadius, colors);
drawAllCircles(1, tree, circleRadius, colors);

function tree = P5(x1, y1, lineLen, nodeNum, tree, theta)
    branchAngle = pi/6; %30
    
    %left side
    %sets x and y for second node 
    [x2, y2] = step(x1, y1, lineLen, theta + branchAngle);
    tree(end+1) = struct('x', x2, 'y', y2, 'children', []);
    leftIndex = length(tree);
    tree(nodeNum).children(end+1) = leftIndex;
    tree(end+1) = struct('x', x2, 'y', (y2-lineLen), 'children',[]);
    leftStraightIndex = length(tree);
    tree(leftIndex).children(end+1) = leftStraightIndex;
    
    %right side
    [x3, y3] = step(x1, y1, lineLen, theta - branchAngle);
    tree(end+1) = struct('x', x3, 'y', y3, 'children', []);
    rightIndex = length(tree);
    tree(nodeNum).children(end+1) = rightIndex;
    tree(end+1) = struct('x', x3, 'y', (y3-lineLen), 'children', []);
    rightStraightIndex = length(tree);
    tree(rightIndex).children(end+1) = rightStraightIndex;
end 

function tree = P12(x1, y1, lineLen, nodeNum, tree, theta)
    branchAngle = pi/6;
    y2 = y1 + lineLen*3;
    tree(end+1) = struct('x', x1, 'y', y2, 'children', []); 
    firstChildIndex = length(tree);
    tree(nodeNum).children(end+1) = firstChildIndex;
    nodeNum = nodeNum + 1; 
    newLen = lineLen * 0.8;

    %left side
    [x2, y2] = step(x1, y2, lineLen, theta - branchAngle);
    tree(end+1) = struct('x', x2, 'y', y2, 'children', []);
    firstChildIndex = length(tree);
    tree(nodeNum).children(end+1) = firstChildIndex;
    tree = P5(x2, y2, newLen, firstChildIndex, tree, theta);

    %right side
    x2 = x1 + newLen*3;
    tree(end+1) = struct('x', x2, 'y', y2, 'children', []);
    firstChildIndex = length(tree);
    tree(nodeNum).children(end+1) = firstChildIndex;
    tree = P5(x2, y2, newLen, firstChildIndex, tree);
end

function tree = P29(x1, y1, lineLen, nodeNum, tree, theta)
end

function tree = P70(x1, y1, lineLen, nodeNum, tree, theta)
end

function tree = P169(x1, y1, lineLen, nodeNum, tree, theta)
end

function tree = P408(x1, y1, lineLen, nodeNum, tree, theta)
end

function [x2, y2] = step(x1, y1, len, theta)
    x2 = x1 + len*cos(theta);
    y2 = y1 + len*sin(theta);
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
        line([x1, x2], [y1, y2], 'Color', 'black', 'LineWidth', 1.5);
        drawTree(currentIndex, tree, circleRadius, colors);
    end
end
