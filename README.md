# MATLAB MLP Backpropagation Demo

This mini-project implements a simple, fully-connected feedforward neural network (multi-layer perceptron) from scratch in MATLAB, and then verifies the learned weights against a set of manually-computed values.

The architecture is intentionally designed to be fully general, allowing you to build any feedforward MLP topology (dense, sparse, deep, wide, skip-connected, etc.) by specifying the connectivity as a graph.

---

## Contents

Top-level script:

- main.m  
  Builds the example network, trains it, and verifies the weights.

Classes:

- ActivationFunction.m  
  Wrapper around an activation function and its derivative.
- Connection.m  
  Represents a weighted directed edge between nodes.
- Node.m  
  Represents a neuron with activations, deltas, and connection lists.
- Network.m  
  Container for nodes, connections, layers, and architecture-building utilities.

Functions:

- train_mlp.m  
  Implements forward propagation, backpropagation, and SGD weight updates.
- verify_weights.m  
  Compares trained weights with manually specified expected values.

---

## Core Class Overview

ActivationFunction:

- Stores name, activation function handle, and derivative handle.
- Provides apply() and applyDerivative().

Connection:

- Stores fromNode, toNode, and weight.

Node:

- Stores activation function, incoming/outgoing connection indices, activation value, delta value, and layer index.
- Provides functions to register incoming/outgoing edges.

Network:

- Stores all nodes, connections, layers, and input/output indices.
- Key feature: fromAdjacencyMask(), which builds any feedforward network from:
  • layerSizes  
  • per-layer activation functions  
  • an adjacency mask describing allowed node connections  
  • optional initial weights
- courseworkExample() builds a predefined 2-3-1 MLP for demonstration.

---

## How Training Works (train_mlp)

Forward pass:

1. Input nodes are assigned their corresponding sample inputs.
2. For each subsequent layer:
   - Each node computes weighted sum of its parents.
   - Activation is applied via the node’s activation function.

Backward pass:

1. Output layer deltas computed from (target - activation) \* derivative.
2. Hidden layer deltas computed using sum of (child weight \* child delta) multiplied by derivative of activation.

Weight updates:

- Every connection weight is updated using:
  weight += learningRate _ (toNode.delta _ fromNode.activation)

This approach is independent of layer shapes, connection density, or architecture design.

---

## Weight Verification (verify_weights)

This utility:

- Matches each manual edge specification to the corresponding MATLAB-trained weight.
- Computes:
  • Absolute error  
  • Signed difference
- Prints a formatted comparison table.
- Displays several plots (weights per edge, absolute errors, signed differences, histogram).

Useful for validating manual backpropagation derivations against the implemented algorithm.

---

# Generalizing to ANY Feedforward MLP Architecture

This framework is not limited to the example 2–3–1 network.  
Its design allows construction of ANY feedforward neural network because of three principles:

---

## 1. Nodes + Connections Form a General Feedforward Graph

The network is represented as:

- A list of nodes (neurons)
- A list of directed, weighted edges (connections)

Each node stores:

- incomingConnections
- outgoingConnections

Backpropagation uses these lists directly, not fixed matrix shapes.

This means:

- Fully connected layers
- Sparse architectures
- Skip connections
- Irregular topologies
- Arbitrary depth or width  
  are all supported, as long as the graph is acyclic.

No architectural assumptions are baked into the code.

---

## 2. Adjacency Mask Defines the Architecture

You specify the network’s topology using a binary adjacency matrix:

adjMask(i, j) = 1 means a connection exists from node i to node j.

This enables:

- Dense MLPs
- Sparse MLPs
- Bottleneck layers
- Deep networks
- Skip-connected networks (input -> deeper layer)
- Mixed activation functions per layer

Layer sizes and activation functions are defined independently of connectivity.

The fromAdjacencyMask() builder uses:

- layerSizes
- per-layer activation functions
- adjacency mask
  to construct the corresponding graph representation cleanly.

---

## 3. Forward and Backward Passes Are Architecture-Agnostic

Forward propagation:

- A node computes weighted sums from its incoming connections.
- It then applies its activation function.

Backward propagation:

- Hidden nodes compute deltas by summing over outgoing edges.
- Output nodes compute deltas from target values.

Because the algorithm uses connectivity lists:

Forward/backprop automatically work for ANY feedforward DAG,
regardless of:

- number of children
- position in layer stack
- density of connections

---

## 4. Local Weight Updates Do Not Depend on Architecture

Each connection updates its weight using:
grad = toNode.delta \* fromNode.activation

This rule needs only:

- the fromNode activation
- the toNode delta

Thus:

- No assumptions about layer shape
- No dependence on matrix dimensions
- No structural constraints

This is universally valid for any feedforward neural network.

---

## Example: Building a Custom Architecture

To create a network with:

- 3 input nodes
- 5-node hidden layer
- 4-node hidden layer
- 2 output nodes
- Skip connections from input -> second hidden layer

You would specify:
layerSizes = [3 5 4 2]
actFns = {[], sigmoid, sigmoid, linear}
adjMask = (a 14x14 matrix describing all desired connections)

Then:
net = Network.fromAdjacencyMask(layerSizes, actFns, adjMask)

And train normally:
net = train_mlp(net, data, learningRate, epochs)

Everything else works automatically.

---

## Why This Architecture Matters

This design mirrors computation-graph engines (e.g., PyTorch, TensorFlow) at a conceptual level.  
It is flexible, explicit, and excellent for educational use, providing insight into how backpropagation truly flows through arbitrary directed acyclic graphs.

Benefits:

- Extremely flexible architectures
- Easy to visualize and debug
- Encourages deep understanding of backprop mechanisms
- Not tied to matrix algebra formulations

---

## How to Run

1. Place all .m files in the same folder.
2. Navigate to that folder in MATLAB.
3. Run:
   main

MATLAB will:

- Train the network
- Print a verification table
- Display diagnostic plots showing weight comparisons

-
