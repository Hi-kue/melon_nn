# TODO: Implement losses for melon, which measure how wrong a prediction is.
#   - Softmax: turn the output layer's scores into probabilities that add up to 1.
#       - Subtract the largest score in each row first, so exp() can't overflow.
#   - Cross-entropy: compare the probabilities with the correct labels.
#       - forward(scores, labels): return one number, the average over the batch.
#       - backward(): return the gradient for the output layer, which is
#         (probabilities - one-hot labels) / batch size.
