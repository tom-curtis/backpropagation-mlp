function verify_weights(net, manualWeights)
    matlabWeights = arrayfun(@(c) c.weight, net.connections).';

    absError  = abs(manualWeights - matlabWeights);

    fprintf('\n=== Verification of MATLAB vs Manual Weight Updates ===\n\n');
    fprintf('    Weight   Manual\t   MATLAB\t AbsError\n');
    fprintf('    -----------------------------------------------\n');
    for i = 1:length(manualWeights)
        fprintf('    w%-2d     %.6f\t%.6f\t%.6f\n', ...
            i, manualWeights(i), matlabWeights(i), absError(i));
    end

    figure;
    subplot(1,2,1);
    bar([manualWeights(:), matlabWeights(:)]);
    title('Manual vs MATLAB Weights');
    xlabel('Weight Index (w1..w9)');
    ylabel('Weight Value');
    legend('Manual', 'MATLAB', 'Location', 'best');
    grid on;

    subplot(1,2,2);
    stem(absError, 'LineWidth', 1.5);
    title('Absolute Error |Manual - MATLAB|');
    xlabel('Weight Index (w1..w9)');
    ylabel('Absolute Error');
    grid on;
end
