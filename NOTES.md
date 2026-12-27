# Melon Notes

Provided below are some of the notes that I took for understanding a neural network before
working with one. I find it fascinating, but at the same time easily understandable once
you understand some of the key components of what it takes to make a neural network.

## The Picture, at a Glance

A neural network is a function, very loosely inspired by how human brains actually operate.
Its made entily with nodes, each of those nodes have a weight from the previous layer's
output (transference of weight?), adds biases, and applies an activation function. The
activation function is a nonlinear mathematical function that takes the **weighted sum**
of all neurons, which is a single number and transforms it into new outpout to pass on
to the next layer of neurons.

How do neurons get their weights to then provide a weighted sum?

Every neuron first starts with weights that start off as random numbers, then eventually
through the process of training, do they become meaningful data points. There is a loop
for training which revolves around the following:

- Forward pass;
- Measuring the error;
- Backpropagation;
- Updating the weights;

The forward pass is a batch of inputs that flow through the network and each neuron computes
its weighted sum, applies activatin, then passes the result onwards. We then have to compare
the prediction in the final layer of the neural network against a loss function to determine
how far our prediction was from the actual answer. Backpropagation is the process of a network
moving backwards from the output and gives weighted neurons a gradient which is a number that
says to "nudge me this way to reduce the errors". The weights are continously updated over
over until the learning rate is right. The formula for this would be the following:

```py
new_weight = old_weight - learning_rate * gradient
```

## Definitions List

### Structure

| Term | Meaning |
| --- | --- |
| Neuron / node | Computes `a = f(w · x + b)`: weighted sum, plus bias, through an activation function. |
| Perceptron | The original 1950s neuron. Outputs 0 or 1 using a hard step, which gradient descent can't learn from. |
| Layer | A group of neurons that process the same input in parallel. One matrix operation in numpy. |
| Input layer | The data itself. No weights, no biases, no computation. |
| Hidden layer | Any layer between input and output. |
| Output layer | Produces the prediction. |
| Multilayer perceptron (MLP) | The basic fully connected network. This is what we are building. |

### Parts of a Layer

| Term | Meaning |
| --- | --- |
| Weights (`W`) | Learned numbers for how strongly each input affects each node. |
| Bias (`b`) | A learned offset, one per node. |
| Activation function | A nonlinearity such as ReLU, sigmoid or tanh. Without it, stacked layers collapse into one linear layer. |

### Learning

| Term | Meaning |
| --- | --- |
| Forward pass | Running the input through the layers to get a prediction. |
| Loss | One number for how wrong the prediction is, such as MSE or cross-entropy. |
| Gradient | How much the loss changes when a weight or bias is nudged. |
| Backpropagation | Computes every gradient using the chain rule. It does not update anything. |
| Gradient descent | The update step: `W -= learning_rate * dW`. |
| Batch | The subset of the training data used for one update. |
| Epoch | One full pass over the training data. |

## Easy Things You Don't Wanna Miss Up

- *Weights sit between the layers*, not between the nodes in 
the same layer. Each node has on weight per input form the 
previous layer, and a bias. `N = W|B`
- *The input layer usually is never counted*, a single layer
network is `input ➜ output` while a 2-layer network consists of
`input ➜ hidden layers ➜ output`.
- *The weights are stored per layer* as a single matrix not per node.

## Shapes

<!-- TODO: Add information about shapes, I don't really understand this yet. -->

## The Training Loop

The training loop first starts with the forward pass, then moves towards
the loss followed by backpropagation and updating ther weights and biases
until it (neural network) gets relatively better at predcictions.

`Forward Pass ➜ Loss Measure ➜ Backpropagration ➜ Updating Weights`

1. **Forward pass:** make a prediction.
2. **Loss:** measure how wrong it is.
3. **Backpropagation:** compute the gradients.
4. **Update:** adjust the weights and biases.

Repeat for each batch, over many epochs. The definition of epoches can
be found within [Learning Definition](#learning).

## The Math We Need To Understand

The match we need in order to be able to build the neural network from
scratch will be the following:

1. *Matrix Multiplication* numpy does it, but we need to follow the shapes.
2. *Derivatives* "if I nudge this weight, how much does the error change?"
3. *The Chain Rule* multiplying those effects back through the layers. This is the hardest part. Learn it on a tiny network with real numbers.

## Images as Input

Images are flattened into one long array, as we found out from the Shanghai
paper and github repo. Each value becomes one input node from the image
dimensions and to determine this we simple multiply `width x height` to 
get input nodes.

| Image | Calculation | Input nodes |
| --- | --- | --- |
| Handwritten Digits, Grayscale | 28 x 28 | 784 |
| Melon at 64x64, Grayscale | 64 x 64 | 4,096 |
| Melon at 64x64, Color | 64 x 64 x 3 | 12,288 |

64x64 is just an example size, the larger the image we have the more
input nodes we would need to create.

```python
import numpy as np
from PIL import Image

img = Image.open(path).convert("RGB").resize((64, 64)) # resize to 64x64
x = np.asarray(img, dtype=np.float32).reshape(-1) / 255.0 # flatten, scale to 0-1
```

<!-- TODO: Add some more information here about image inputs for melon. -->

## Implementation Plan

For the implementation plan, we have to keep this simple enough for
us to be able to complete it, but difficult enough for us to be able
to work on top of the knowledge we gain from understanding neural 
networks in theory before diving into practicals. Here is what I have
right now:

1. We need to build the neural network to train on handwritten digits first.
   - Handwritten digits are known to work so a failure will point us to our code over trying to figure out whats wrong with the data.
2. We need to collect photos of melons from various sizes, types, and pigements for melons.
   - Collecting images are relatively easy, but labelling each will take
   some solid time.
3. Preprocessing is important for images, we should keep everything within
a single fixed size as this is essential for the neural network to be able
to understand.
   - This stage is difficult because we need to also determine our **objective**.
4. Changing the input/output sizes and retaining/retuning is going to be the
most annoying part unless we get some agent to run some training tests and
alter data to just get it above the threshold we are lookingh for.
