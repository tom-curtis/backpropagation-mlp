net = Network.courseworkExample();

trainingData  = [0 1 1; 1 0 1];% X1, X2, Target
learningRate = 0.2;
maxEpochs   = 1;

trainedNet = train_mlp(net, trainingData, learningRate, maxEpochs);

% [fromNode, toNode, expectedWeight]
manualEdges = [
    1 3  0.1083;
    1 6  0.0670;
    1 4 -0.2996;
    2 4  0.1951;
    2 6  0.0980;
    2 5  0.3097;
    5 6  0.3972;
    4 6  0.0799;
    3 6  0.2867;
];
verify_weights(trainedNet, manualEdges);