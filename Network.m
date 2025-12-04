classdef Network
    properties
        nodes
        connections
        layers
        inputNodeIndices
        outputNodeIndices
    end

    methods
        function obj = Network(nodes, connections, layers, inputIdx, outputIdx)
            if nargin > 0
                obj.nodes             = nodes;
                obj.connections       = connections;
                obj.layers            = layers;
                obj.inputNodeIndices  = inputIdx;
                obj.outputNodeIndices = outputIdx;
            end
        end
    end

    methods (Static)
        function net = fromAdjacencyMask(layerSizes, actFns, adjMask, initialWeights)
            numLayers  = numel(layerSizes);
            totalNodes = sum(layerSizes);

            assert(all(size(adjMask) == [totalNodes totalNodes]), ...
                'adjMask must be %d x %d', totalNodes, totalNodes);

            nodes(totalNodes) = Node([], 0); 
            layers = cell(1, numLayers);

            idx = 0;
            for L = 1:numLayers
                nInLayer = layerSizes(L);
                for i = 1:nInLayer
                    idx = idx + 1;
                    nodes(idx)   = Node(actFns{L}, L);
                    layers{L}(i) = idx;
                end
            end

            numConnections = nnz(adjMask);
            connections(numConnections) = Connection(0,0,0);

            if nargin < 4 || isempty(initialWeights)
                initialWeights = randn(numConnections, 1) * 0.1;
            else
                assert(numel(initialWeights) == numConnections, ...
                    'initialWeights must have %d elements.', numConnections);
            end

            cIdx = 0;
            wIdx = 0;
            for i = 1:totalNodes
                for j = 1:totalNodes
                    if adjMask(i,j) ~= 0
                        cIdx = cIdx + 1;
                        wIdx = wIdx + 1;

                        w = initialWeights(wIdx);

                        connections(cIdx) = Connection(i, j, w);

                        % register with nodes
                        nodes(i) = nodes(i).addOutgoing(cIdx);
                        nodes(j) = nodes(j).addIncoming(cIdx);
                    end
                end
            end

            inputIdx  = layers{1};
            outputIdx = layers{end};

            net = Network(nodes, connections, layers, inputIdx, outputIdx);
        end

        function net = courseworkExample()
            layerSizes = [2 3 1];  % nodes: 1,2 (in), 3,4,5 (hid), 6 (out)

            sigmoid = ActivationFunction('sigmoid', ...
                @(z) 1./(1 + exp(-z)), ...
                @(a) a .* (1 - a));

            linear = ActivationFunction('linear', ...
                @(z) z, ...
                @(a) 1);

            actFns = {[], sigmoid, linear};

            adjMask = [
                0 0 1 1 0 1;  % from node 1
                0 0 0 1 1 1;  % from node 2
                0 0 0 0 0 1;  % from node 3
                0 0 0 0 0 1;  % from node 4
                0 0 0 0 0 1;  % from node 5
                0 0 0 0 0 0;  % from node 6
            ];

            w1 = 0.1;   w2 = -0.1;  w3 = -0.3;
            w4 = 0.2;   w5 = -0.1;  w6 = 0.3;
            w7 = 0.2;   w8 = -0.1;  w9 = 0.1;

            weights = [
                w1; 
                w3; 
                w2;
                w4; 
                w6;  
                w5; 
                w9; 
                w8;  
                w7 
            ];

            net = Network.fromAdjacencyMask(layerSizes, actFns, adjMask, weights);
        end
    end
end
