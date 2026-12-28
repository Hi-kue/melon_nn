# TODO: Implement the network for melon, which chains the layers together.
#   - forward(X): pass X through every layer in order and return the scores.
#   - backward(grad): pass the gradient through every layer in reverse order.
#   - update(learning_rate): W -= learning_rate * dW and b -= learning_rate * db.
#   - predict(X): return the class with the highest score for each image.
#   - save(path) and load(path): store the weights and biases along with the layer
#     sizes, so that changing the settings later doesn't break an older model.
# 
# NOTE: Nothing in nn/ should know about melons, it only works with arrays. (move this over to __init__)
