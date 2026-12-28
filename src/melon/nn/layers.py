# TODO: Implement layers for melon. Every layer has a forward and a backward step.
#   - Dense: holds the weights (W) and biases (b).
#       - Start W as small random numbers and b as zeros.
#       - forward(X): return X @ W + b, and remember X for the backward step.
#       - backward(grad): work out dW and db, then return the gradient for the
#         previous layer. dW has the same shape as W, and db the same shape as b.
#   - ReLU: has nothing to learn.
#       - forward(X): keep positive numbers and turn negative ones into 0.
#       - backward(grad): pass the gradient through only where X was positive.
