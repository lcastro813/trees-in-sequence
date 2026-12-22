%Current state: creates tree with blank lines on white background.
%Might be some version of structureTree, not sure how or why

rows = 400;
cols = 1000;

I = ones(rows, cols, 3);

imshow(I);
hold on;

tree = struct('x', {}, 'y', {}, 'children', {});
tree(1) = struct('x', 500, 'y', 100, 'children', []);
tree = P408(500, 100, 3, 1, tree);

%tree = P5(100, 100, 10, 1, tree);
%tree = P12(100, 100, 3, 1, tree);

drawTree(1, tree);

%rotates
set(gca, 'YDir', 'normal'); % optional
view(180, -90);

function tree = P5(x1, y1, lineLen, nodeNum, tree)
    %left side
    x2 = x1 - lineLen*2;
    y2 = y1 + lineLen*2;
    tree(end+1) = struct('x', x2, 'y', y2, 'children', []);
    firstChildIndex = length(tree);
    tree(nodeNum).children(end+1) = firstChildIndex;
    finalY = y2 + lineLen*3;%lengths of lines going straight down
    tree(end+1) = struct('x', x2, 'y', finalY, 'children', []);
    secondChildIndex = length(tree);
    tree(firstChildIndex).children(end+1) = secondChildIndex;
    
    %right side
    x2 = x1 + lineLen*2;
    tree(end+1) = struct('x', x2, 'y', y2, 'children', []);
    firstChildIndex = length(tree);
    tree(nodeNum).children(end+1) = firstChildIndex;
    tree(end+1) = struct('x', x2, 'y', finalY, 'children', []);
    secondChildIndex = length(tree);
    tree(firstChildIndex).children(end+1) = secondChildIndex;
end

function tree = P12(x1, y1, lineLen, nodeNum, tree)
    y2 = y1 + lineLen*3;
    tree(end+1) = struct('x', x1, 'y', y2, 'children', []); 
    firstChildIndex = length(tree);
    tree(nodeNum).children(end+1) = firstChildIndex;
    nodeNum = nodeNum + 1; 

    %left side
    x2 = x1 - lineLen*3;
    y2 = y2 + lineLen*2;
    tree(end+1) = struct('x', x2, 'y', y2, 'children', []);
    firstChildIndex = length(tree);
    tree(nodeNum).children(end+1) = firstChildIndex;
    tree = P5(x2, y2, lineLen, firstChildIndex, tree);

    %right side
    x2 = x1 + lineLen*3;
    tree(end+1) = struct('x', x2, 'y', y2, 'children', []);
    firstChildIndex = length(tree);
    tree(nodeNum).children(end+1) = firstChildIndex;
    tree = P5(x2, y2, lineLen, firstChildIndex, tree);
end

function tree = P29(x1, y1, lineLen, nodeNum, tree)
    tree = P5(x1, y1, lineLen, nodeNum, tree);

    %left side
    x2 = tree(nodeNum+2).x - lineLen*4;
    y2 = tree(nodeNum+2).y + lineLen*3;
    tree(end+1) = struct('x', x2, 'y', y2, 'children', []);
    firstChildIndex = length(tree);
    tree(nodeNum+2).children(end+1) = firstChildIndex;
    tree = P12(x2, y2, lineLen, firstChildIndex, tree);

    %right side
    x2 = tree(nodeNum+4).x + lineLen*4;
    tree(end+1) = struct('x', x2, 'y', y2, 'children', []);
    firstChildIndex = length(tree);
    tree(nodeNum+4).children(end+1) = firstChildIndex;
    tree = P12(x2, y2, lineLen, firstChildIndex, tree);
end

function tree = P70(x1, y1, lineLen, nodeNum, tree)
    tree = P12(x1, y1, lineLen, nodeNum, tree);
    %left side
    x2 = tree(nodeNum+4).x - lineLen*7.5;
    y2 = tree(nodeNum+4).y + lineLen*5;
    tree(end+1) = struct('x', x2, 'y', y2, 'children', []);
    firstChildIndex = length(tree);
    tree(nodeNum+4).children(end+1) = firstChildIndex;
    tree = P29(x2, y2, lineLen, firstChildIndex, tree);

    %right side
    x2 = tree(nodeNum+11).x + lineLen*7.5;
    tree(end+1) = struct('x', x2, 'y', y2, 'children', []);
    firstChildIndex = length(tree);
    tree(nodeNum+11).children(end+1) = firstChildIndex;
    tree = P29(x2, y2, lineLen, firstChildIndex, tree);
end

function tree = P169 (x1, y1, lineLen, nodeNum, tree)
    tree = P29(x1, y1, lineLen, nodeNum, tree);

    %left side
    x2 = tree(nodeNum+9).x - lineLen*14;
    y2 = tree(nodeNum+9).y + lineLen*5;
    tree(end+1) = struct('x', x2, 'y', y2, 'children', []);
    firstChildIndex = length(tree);
    tree(nodeNum+9).children(end+1) = firstChildIndex;
    tree = P70(x2, y2, lineLen, firstChildIndex, tree);

    %right side
    x2 = tree(nodeNum+28).x + lineLen*14;
    tree(end+1) = struct('x', x2, 'y', y2, 'children', []);
    firstChildIndex = length(tree);
    tree(nodeNum+28).children(end+1) = firstChildIndex;
    tree = P70(x2, y2, lineLen, firstChildIndex, tree);
end

function tree = P408 (x1, y1, lineLen, nodeNum, tree)
    tree = P70(x1, y1, lineLen, nodeNum, tree);

    %left side
    x2 = tree(nodeNum+21).x - lineLen*27;
    y2 = tree(nodeNum+21).y + lineLen*10;
    tree(end+1) = struct('x', x2, 'y', y2, 'children', []);
    firstChildIndex = length(tree);
    tree(nodeNum+21).children(end+1) = firstChildIndex;
    tree = P169(x2, y2, lineLen, firstChildIndex, tree);

    %right side
    x2 = tree(nodeNum+69).x + lineLen*27;
    tree(end+1) = struct('x', x2, 'y', y2, 'children', []);
    firstChildIndex = length(tree);
    tree(nodeNum+69).children(end+1) = firstChildIndex;
    tree = P169(x2, y2, lineLen, firstChildIndex, tree);
end

function drawTree(nodeIndex, tree)
    x1 = tree(nodeIndex).x;
    y1 = tree(nodeIndex).y;
    for i = 1:length(tree(nodeIndex).children)
        currentIndex = tree(nodeIndex).children(i);
        x2 = tree(currentIndex).x;
        y2 = tree(currentIndex).y;
        line([x1, x2], [y1, y2], 'Color', 'black', 'LineWidth', 1.5);
        drawTree(currentIndex, tree);
    end
end
