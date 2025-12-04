function verify_weights(net, manualEdges)
    fromManual    = manualEdges(:, 1);
    toManual      = manualEdges(:, 2);
    manualWeights = manualEdges(:, 3);
    n             = size(manualEdges, 1);

    fromAll = arrayfun(@(c) c.fromNode, net.connections);
    toAll   = arrayfun(@(c) c.toNode,   net.connections);

    matlabWeights = zeros(n,1);

    for i = 1:n
        f = fromManual(i);
        t = toManual(i);

        idx = find(fromAll == f & toAll == t, 1);

        if isempty(idx)
            error('verify_weights:ConnectionNotFound', ...
                'No connection found for edge %d -> %d (row %d).', f, t, i);
        end

        matlabWeights(i) = net.connections(idx).weight;
    end

    absError  = abs(manualWeights - matlabWeights);
    diffError = matlabWeights - manualWeights;

    fprintf('\n=== Verification of MATLAB vs Manual Weight Updates ===\n\n');
    fprintf('    Edge   From  To    Manual\t   MATLAB\t  Diff\t      |Diff|\n');
    fprintf('    ---------------------------------------------------------------------\n');
    for i = 1:n
        fprintf('    w%-2d   %3d  %3d   %.6f\t%.6f\t% .6e\t%.6e\n', ...
            i, fromManual(i), toManual(i), ...
            manualWeights(i), matlabWeights(i), diffError(i), absError(i));
    end

    edgeLabels = arrayfun(@(k) sprintf('w%d', k), 1:n, 'UniformOutput', false);

    figure('Name','Weight Verification','Color','w');
    t = tiledlayout(2,2, 'TileSpacing','compact', 'Padding','compact');
    title(t, 'Manual vs MATLAB Backprop Weights');

    nexttile;
    hold on;
    plot(1:n, manualWeights, 'o-', 'LineWidth', 1.5);
    plot(1:n, matlabWeights, 's--', 'LineWidth', 1.5);
    hold off;
    grid on;
    xlim([0.5, n + 0.5]);
    xticks(1:n);
    xticklabels(edgeLabels);
    xlabel('Edge (w1..wN)');
    ylabel('Weight value');
    legend('Manual', 'MATLAB', 'Location', 'best');
    title('Weights per Edge');

    nexttile;
    bar(1:n, absError);
    grid on;
    xlim([0.5, n + 0.5]);
    xticks(1:n);
    xticklabels(edgeLabels);
    xlabel('Edge (w1..wN)');
    ylabel('|Manual - MATLAB|');
    title('Absolute Error per Edge');

    if n <= 12
        hold on;
        for k = 1:n
            text(k, absError(k), sprintf('%.1e', absError(k)), ...
                'HorizontalAlignment','center', ...
                'VerticalAlignment','bottom', ...
                'FontSize',8);
        end
        hold off;
    end

    nexttile;
    stem(1:n, diffError, 'LineWidth', 1.2, 'Marker','none');
    hold on;
    yline(0, '-', 'Zero');
    hold off;
    grid on;
    xlim([0.5, n + 0.5]);
    xticks(1:n);
    xticklabels(edgeLabels);
    xlabel('Edge (w1..wN)');
    ylabel('MATLAB - Manual');
    title('Signed Difference per Edge');

    maxDiff = max(abs(diffError));
    if maxDiff > 0
        ylim(1.1 * [-maxDiff, maxDiff]);
    end

    nexttile;
    histogram(absError, max(3, min(10, n)));
    grid on;
    xlabel('|Manual - MATLAB|');
    ylabel('Count');
    title('Distribution of Absolute Errors');

end
