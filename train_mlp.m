function net = train_mlp(net, trainingData, learningRate, epochs)
    numLayers  = numel(net.layers);
    numSamples = size(trainingData, 1);

    for epoch = 1:epochs
        for n = 1:numSamples

            x = trainingData(n, 1:end-1);  
            t = trainingData(n, end);

            for k = 1:numel(net.inputNodeIndices)
                idx = net.inputNodeIndices(k);
                net.nodes(idx).activation = x(k);
            end

            for L = 2:numLayers
                layerNodeIndices = net.layers{L};
                for ni = layerNodeIndices
                    node = net.nodes(ni);

                    z = 0;
                    for cIdx = node.incomingConnections
                        conn = net.connections(cIdx);
                        fromNode = net.nodes(conn.fromNode);
                        z = z + fromNode.activation * conn.weight;
                    end

                    node.activation = node.activationFunction.apply(z);
                    net.nodes(ni) = node;
                end
            end

            for L = numLayers:-1:2
                nodeIndices = net.layers{L};

                for j = nodeIndices
                    node = net.nodes(j);

                    % Output layer
                    if L == numLayers
                        error = t - node.activation;
                        deriv = node.activationFunction.applyDerivative(node.activation);
                        node.delta = deriv * error;

                    else
                        sumTerm = 0;
                        for cIdx = node.outgoingConnections
                            conn  = net.connections(cIdx);
                            child = net.nodes(conn.toNode);
                            sumTerm = sumTerm + conn.weight * child.delta;
                        end

                        deriv = node.activationFunction.applyDerivative(node.activation);
                        node.delta = deriv * sumTerm;
                    end

                    net.nodes(j) = node;
                end
            end

            for cIdx = 1:numel(net.connections)
                conn = net.connections(cIdx);

                fromNode = net.nodes(conn.fromNode);
                toNode   = net.nodes(conn.toNode);

                grad = toNode.delta * fromNode.activation;
                conn.weight = conn.weight + learningRate * grad;

                net.connections(cIdx) = conn;
            end
        end
    end
end
