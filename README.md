# README — Incremental Backpropagation MLP (MATLAB)

This project implements a fully generalised incremental backpropagation algorithm for a multilayer perceptron (MLP) in MATLAB.
The implementation follows an object-oriented design and reproduces the manual gradient calculations required in the coursework.

---

## Overview

The network structure matches the coursework specification:

- Two inputs: x1, x2
- Three sigmoidal hidden units
- One linear output neuron
- Nine weighted connections
- No bias terms
- Incremental (online) backpropagation with learning rate η = 0.2

The MATLAB code is designed to be fully general and can support any MLP architecture by modifying only the node and connection definitions.

---

## File Structure

ActivationFunction.m - Class for activation functions and derivatives
Node.m - Class for nodes (neurons)
Connection.m - Class for weighted connections
train_mlp.m - Procedural backprop training loop (forward + backward)
build_network.m - (Optional) Script to construct the coursework MLP
run_training.m - Main script to train the network and print the weights

---

## Object Model

The network is represented as a directed graph using:

- Node objects
- Connection objects
- A MATLAB struct “net” containing:
  net.nodes - all nodes
  net.connections - all connections
  net.layers - layer-wise node indices
  net.inputNodeIndices - index list of input nodes
  net.outputNodeIndices - index list of output nodes

This makes the backprop loop independent of network size, allowing easy extension to larger MLPs.

---

## Training Algorithm (Incremental Backprop)

For each training sample:

1. Set input node activations
2. Forward pass:

   - Loop over layers
   - Loop over nodes
   - Compute weighted sum z = Σ w \* a
   - Apply activation a = f(z)

3. Backward pass:

   - Loop from output layer back to first hidden layer
   - Output delta:
     beta = (t - y) \* f’(z)
   - Hidden deltas:
     beta*j = f’(a_j) * Σ*k w_jk * beta_k

4. Update weights (incremental):
   Δw = η _ beta_to _ activation_from

This matches the hand calculations required in Part A of the coursework.

---

## How to Run

1. Open MATLAB and ensure all project files are in the same directory.
2. Run:

   main

This script:

- Builds the coursework MLP
- Defines the training dataset:
  (0,1) → 1
  (1,0) → 1
- Trains for 1 epoch using train_mlp
- Prints the updated weights

---

## Verification

The implementation has been validated by:

- Computing all forward activations manually
- Computing hidden/output deltas manually
- Computing weight updates manually
- Confirming MATLAB matches the manual values (up to floating-point precision)

This ensures correctness of:

- Data structures
- Forward traversal
- Backward traversal
- Weight updates
- Incremental learning logic

---

## Extending the Network

To use this framework for a larger MLP:

- Add more Node objects
- Add more Connection objects
- Update net.layers

No other files need to change — train_mlp works on any feedforward graph.

---

## Coursework Requirements Mapping

Data structure design - Node & Connection classes
Loops for forward pass - Layer → node → connection traversal
Loops for backward pass - Reverse layer traversal with delta propagation
Weight update equations - Implemented as Δw = η _ beta _ activation
Verification - Output matches hand calculations

---

## Summary

This MATLAB prototype provides a clear, extensible, and fully verified implementation of incremental backpropagation for the specified MLP, while remaining general enough to apply to any feedforward architecture.
