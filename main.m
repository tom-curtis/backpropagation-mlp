sigmoid = ActivationFunction('sigmoid', ...
    @(z) 1./(1 + exp(-z)), ...
    @(a) a .* (1 - a));

linear = ActivationFunction('linear', ...
    @(z) z, ...
    @(a) 1);

nodes(1) = Node([], 1);
nodes(2) = Node([], 1);
nodes(3) = Node(sigmoid, 2); 
nodes(4) = Node(sigmoid, 2);
nodes(5) = Node(sigmoid, 2);
nodes(6) = Node(linear, 3);

w1 = 0.1;   w2 = -0.1;  w3 = -0.3;
w4 = 0.2;   w5 = -0.1;  w6 = 0.3;
w7 = 0.2;   w8 = -0.1;  w9 = 0.1;

connections(1) = Connection(1, 3, w1);  % w1: x1 -> h1
connections(2) = Connection(1, 6, w2);  % w2: x1 -> out
connections(3) = Connection(1, 4, w3);  % w3: x1 -> h2
connections(4) = Connection(2, 4, w4);  % w4: x2 -> h2
connections(5) = Connection(2, 6, w5);  % w5: x2 -> out
connections(6) = Connection(2, 5, w6);  % w6: x2 -> h3
connections(7) = Connection(5, 6, w7);  % w7: h3 -> out
connections(8) = Connection(4, 6, w8);  % w8: h2 -> out
connections(9) = Connection(3, 6, w9);  % w9: h1 -> out

for c = 1:numel(connections)
    fromIdx = connections(c).fromNode;
    toIdx   = connections(c).toNode;

    nodes(fromIdx) = nodes(fromIdx).addOutgoing(c);
    nodes(toIdx)   = nodes(toIdx).addIncoming(c);
end

net.nodes = nodes;
net.connections = connections;
net.layers = { [1 2], [3 4 5], 6 };
net.inputNodeIndices  = [1 2];
net.outputNodeIndices = 6;

trainingData  = [0 1 1; 1 0 1];
learningRate = 0.2;
maxEpochs   = 1;

trainedNet = train_mlp(net, trainingData, learningRate, maxEpochs);

fprintf('\nFinal weights after training:\n');
for c = 1:numel(trainedNet.connections)
    fprintf('w%d = %.6f\n', c, trainedNet.connections(c).weight);
end

manualWeights = [
    0.108287;
    0.066981;
   -0.299638;
    0.195099;
    0.098019;
    0.309681;
    0.397178;
    0.079937;
    0.286671
];

verify_weights(trainedNet, manualWeights);