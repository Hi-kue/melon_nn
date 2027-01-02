'''
Neural Network implementation for MNN: Melon Neural Network.
------------------------------------------------------------
A simple, straightforward implementation of a Neural Network 
made from the ground up to demonstrate basic concepts of 
Neural Networks, and how they work. This is also made without
PyTorch as a way to compare our efforts to the more advanced
libraries out there. Numpy will still be used. As for the
future, it may be updated to include more advanced functions,
and tackle arrays and matrix multiplication.
'''
# Imports
# import numpy as np

class Perceptron:
    '''
    Perceptron class representing a single neuron in a neural network. 
    It takes an input vector, applies weights and bias.
    Produces an output based on the weighted sum of inputs.
    '''
    def __init__(self, n, weights = None, bias = None):
        self.weights = weights if weights is not None else [0] * n
        self.bias = bias if bias is not None else 0

        if weights is not None and len(weights) != n:
            raise ValueError("Weights length must match the number of inputs.")

    def forward(self, inputs):
        if len(inputs) != len(self.weights):
            raise ValueError("Number of inputs must match number of weights.")

        s = self.bias
        for i in range(len(inputs)):
            s += self.weights[i] * inputs[i]
        return s

class NeuralNetwork:
    '''
    Neural Network class representing a simple forward neural network.
    '''
    def __init__(self, sizes):
        self.layers = []

        for i in range(1, len(sizes)):
            n_inputs = sizes[i - 1]
            n_neurons = sizes[i]
            layer = [Perceptron(n_inputs) for _ in range(n_neurons)]
            self.layers.append(layer)

    def predict(self, inputs):
        current = inputs

        for layer in self.layers:
            layer_outputs = []

            for perceptron in layer:
                layer_outputs.append(perceptron.forward(current))
            current = layer_outputs

        return current

    def propagate(self):
        raise NotImplementedError("Backpropagation is not implemented yet.")

    # This may be used in the future after making the base: forward = np.dot(weights, inputs) + bias

'''
Testing the Neural Network implementation.
------------------------------------------------------------
'''
if __name__ == "__main__":
    # TEST 1: network structure
    net = NeuralNetwork([2, 3, 1])
    print("Layers:", len(net.layers))                    # expect 2
    print("Layer 1 neurons:", len(net.layers[0]))        # expect 3
    print("Layer 2 neurons:", len(net.layers[1]))        # expect 1
    print("Layer 1 n:", len(net.layers[0][0].weights))   # expect 2
    print("Layer 2 n:", len(net.layers[1][0].weights))   # expect 3

    # TEST 2: forward pass, untrained (all zeros)
    print("Untrained output:", net.predict([1.0, 2.0]))  # expect [0.0]

    # TEST 3: forward pass with manually set weights
    net.layers[0][0].weights = [1.0, 2.0]
    net.layers[0][0].bias = 0.5

    net.layers[1][0].weights = [1.0, 0.0, 0.0]
    net.layers[1][0].bias = 0.0

    print("Manual-weights output:", net.predict([1.0, 2.0]))  # expect != [0.0]