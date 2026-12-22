%Current state: Creates tree with blank lines on white background. Head node at the top, top to bottom tree
rows = 400;
cols = 600;

I = ones(rows, cols, 3);

imshow(I);
hold on;

global tree;
tree = struct('x', {}, 'y', {}, 'children', {});
tree(1) = struct('x', 300, 'y', 100, 'children', []);
P70(300, 100, 10, 1);
drawTree(1);

function P5(x1, y1, lineLen, nodeNum)
    global tree;
    %left side
    x2 = x1 - lineLen*2;
    y2 = y1 + lineLen*2;
    tree(end+1) = struct('x', x2, 'y', y2, 'children', []);
    firstChildIndex = length(tree);
    tree(nodeNum).children(end+1) = firstChildIndex;
    finalY = y2 + lineLen;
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

function drawTree(nodeIndex)
    global tree;
    x1 = tree(nodeIndex).x;
    y1 = tree(nodeIndex).y;
    for i = 1:length(tree(nodeIndex).children)
        currentIndex = tree(nodeIndex).children(i);
        x2 = tree(currentIndex).x;
        y2 = tree(currentIndex).y;
        line([x1, x2], [y1, y2], 'Color', 'black', 'LineWidth', 1.5);
        drawTree(currentIndex);
    end
end

function P12(x1, y1, lineLen, nodeNum)
    global tree;
    y2 = y1 + lineLen;
    tree(end+1) = struct('x', x1, 'y', y2, 'children', []); 
    %left side
    x2 = x1 - lineLen*3;
    y2 = y2 + lineLen*2;
    tree(end+1) = struct('x', x2, 'y', y2, 'children', []);
    firstChildIndex = length(tree);
    tree(nodeNum).children(end+1) = firstChildIndex;
    P5(x2, y2, lineLen, firstChildIndex);

    %right side
    x2 = x1 + lineLen*3;
    tree(end+1) = struct('x', x2, 'y', y2, 'children', []);
    firstChildIndex = length(tree);
    tree(nodeNum).children(end+1) = firstChildIndex;
    P5(x2, y2, lineLen, firstChildIndex);
end

function P29(x1, y1, lineLen, nodeNum)
    global tree;
    P5(x1, y1, lineLen, nodeNum);

    %left side
    x2 = tree(nodeNum+2).x - lineLen*4;
    y2 = tree(nodeNum+2).y + lineLen*2;
    tree(end+1) = struct('x', x2, 'y', y2, 'children', []);
    firstChildIndex = length(tree);
    tree(nodeNum+2).children(end+1) = firstChildIndex;
    P12(x2, y2, lineLen, firstChildIndex);

    %right side
    x2 = tree(nodeNum+4).x + lineLen*4;
    tree(end+1) = struct('x', x2, 'y', y2, 'children', []);
    firstChildIndex = length(tree);
    tree(nodeNum+4).children(end+1) = firstChildIndex;
    P12(x2, y2, lineLen, firstChildIndex);
end

function P70(x1, y1, lineLen, nodeNum)
    global tree;
    P12(x1, y1, lineLen, nodeNum);
    %left side
    x2 = tree(nodeNum+4).x - lineLen*7.5;
    y2 = tree(nodeNum+4).y + lineLen*2;
    tree(end+1) = struct('x', x2, 'y', y2, 'children', []);
    firstChildIndex = length(tree);
    tree(nodeNum+4).children(end+1) = firstChildIndex;
    P29(x2, y2, lineLen, firstChildIndex);

    %right side
    x2 = tree(nodeNum+11).x + lineLen*7.5;
    tree(end+1) = struct('x', x2, 'y', y2, 'children', []);
    firstChildIndex = length(tree);
    tree(nodeNum+11).children(end+1) = firstChildIndex;
    P29(x2, y2, lineLen, firstChildIndex);
end
