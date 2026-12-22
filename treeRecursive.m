function tree = main()
    seed = 0;
    rng(seed);

    %Version with color, 985 nodes, different line lengths
    rows = 5000;
    cols = 5000;
    
    %black background
    bg = .13;
    I = bg * ones(rows, cols, 3);
    imshow(I);
    hold on;
    
    tree = pellTree(cols/2, 100, 50, 12);
    
    colors = hsv(length(tree));
    circleRadius = 5;
    
    %rotates
    axis image
    axis off
    set(gca, 'YDir', 'normal');
    
    drawTree(1, tree, circleRadius, colors);
end

% Creates a Pell Tree! P(1) = 0, P(2) = 1, P(3) = 2, ...
% Smallest tree which can be created is P(2) = 1, this is treated as n = 1
function tree = pellTree(x, y, lineLen, n)
    tree = pellTreeRecursive([], x, y, 0, lineLen, n);
end

function node = makeNode(x, y)
    node = struct('x', x, 'y', y, 'children', []);
end

function [xr, yr] = left_origin(x, y, lineLen, n)
    xr = x - lineLen * n * 0.5;
    yr = y + lineLen * 2;
end

function [xr, yr] = right_origin(x, y, lineLen, n)
    xr = x + lineLen * n * 0.5;
    yr = y + lineLen * 2;
end

function [tree, leftNode, rightNode] = pellTreeRecursive(tree, x, y, rootNum, lineLen, n)
    % End Condition
    if n <= 2
        if n <= 1
            tree = combineSubtree(tree, P1(x, y), rootNum);
        elseif n == 2
            tree = P2(tree, x, y, lineLen * 0.8, rootNum);
        end
        leftNode = length(tree);
        rightNode = length(tree);
        return
    end
    
    % Recursive Step
    % Root
    [ tree, leftRoot, rightRoot ] = pellTreeRecursive(tree, x, y, rootNum, lineLen, n - 2);
    % Left
    [xl, yl] = left_origin(tree(leftRoot).x, tree(leftRoot).y, lineLen, n);
    [ tree, leftLeft, leftRight ] = pellTreeRecursive(tree, xl, yl, leftRoot, 0.8 * lineLen, n - 1);
    % Right 
    [xr, yr] = right_origin(tree(rightRoot).x, tree(rightRoot).y, lineLen, n);
    [ tree, rightLeft, rightRight ] = pellTreeRecursive(tree, xr, yr, rightRoot, 0.8 * lineLen, n - 1);

    leftNode = leftLeft;
    rightNode = rightRight;
end

function tree = P1(x1, y1)
    tree = makeNode(x1, y1);
end

function tree = P2(tree, x1, y1, lineLen, rootNum)
    tree = combineSubtree(tree, P1(x1, y1), rootNum);
    y2 = y1 + lineLen * 6;
    tree = combineSubtree(tree, P1(x1, y2), length(tree));
end

function tree = combineSubtree(tree, subtree, subtreeRootNum)
    oldTreeLength = length(tree);
    tree = [tree subtree];
    if oldTreeLength ~= 0
        tree(subtreeRootNum).children(end + 1) = oldTreeLength + 1;
    end
end

function result = randomBetweenBounds(lower, upper)
    result = lower + (upper - lower) .* rand();
end

function drawCircle(x, y, circleRadius, color)
    theta = linspace(0, 2*pi, 20);
    xc = x + circleRadius*cos(theta);
    yc = y + circleRadius*sin(theta);
    fill(xc, yc, color, 'EdgeColor', 'none');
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
    drawCircle(x1, y1, circleRadius, colors(nodeIndex, :));
end

tree = main();
