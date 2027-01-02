[![Python](https://img.shields.io/badge/-Python_3.13-black?style=flat&logo=python&logoColor=3776AB)](https://www.python.org/)
[![NumPy](https://img.shields.io/badge/-NumPy-black?style=flat&logo=numpy&logoColor=4DABCF)](https://numpy.org/)
[![uv](https://img.shields.io/badge/-uv-black?style=flat&logo=uv&logoColor=DE5FE9)](https://docs.astral.sh/uv/)

# Melon Neural Network (MNN)

> A neural network built from the ground up to tell melons apart from other fruits.

Give Melon a photo of a fruit and it should answer one question first: is this a melon? If it is, Melon looks closer at the melon itself, such as its color and whether it looks sick.

The goal is to learn how neural networks work by building one, including the forward pass, the loss, backpropagation and the weight updates.

## Table of Contents

- [Melon Neural Network (MNN)](#melon-neural-network-mnn)
  - [Table of Contents](#table-of-contents)
  - [What Melon Looks For](#what-melon-looks-for)
  - [How It Works](#how-it-works)
  - [Getting Started](#getting-started)
  - [Commands](#commands)
  - [Project Structure](#project-structure)
  - [Roadmap](#roadmap)
  - [License](#license)

## What Melon Looks For

Everything is judged from an image. These are the planned outputs:

| Attribute | Question it answers |
| --- | --- |
| Melon or not | Is this a melon or another fruit? |
| Color pigment | What color is the melon? |
| Health | Does the melon look healthy or sick? |
| Other metrics | Still being decided. Size and type of melon are candidates. |

## How It Works

The plan is a multilayer perceptron (MLP), the basic fully connected network:

1. **Prepare the image:** resize it to a fixed size, flatten it into one long array and scale each value to between 0 and 1.
2. **Forward pass:** send the values through the layers to get a prediction.
3. **Loss:** measure how wrong the prediction is.
4. **Backpropagation:** work out how much each weight and bias contributed to the error.
5. **Update:** adjust the weights and biases to reduce the error.

Steps 2 to 5 repeat for each batch of images, over many epochs:

```py
new_weight = old_weight - learning_rate * gradient
```

The image size decides how many input nodes the network needs. For example, a 64 x 64 color image has 64 x 64 x 3 = 12,288 of them. The final size hasn't been chosen yet.

[`NOTES.md`](./NOTES.md) covers the theory in more depth, with definitions for each term.

## Getting Started

You need [Python](https://www.python.org/) 3.13 or newer, [uv](https://docs.astral.sh/uv/) and Make. The scripts run with Bash, so on Windows use Git Bash.

1. Clone the repository:

   ```bash
   git clone https://github.com/Hi-kue/melon_nn.git
   cd melon_nn
   ```

2. Install the dependencies:

   ```bash
   make setup
   ```

3. Run Melon, which only prints a greeting for now:

   ```bash
   make run
   ```

## Commands

| Command | What it does |
| --- | --- |
| `make setup` | Makes the scripts executable and installs dependencies. |
| `make run` | Runs Melon. Pass options with `ARGS="..."`. |
| `make dev` | Does everything `make build` does, then runs Melon. |
| `make build` | Cleans, formats, lints and tests, then builds into `dist/`. |
| `make test` | Runs the tests. |
| `make check` | Checks linting and formatting without changing files. |
| `make format` | Formats the code. |
| `make clean` | Removes build and cache files, after asking first. |
| `make dvc-run` | Records dataset changes with DVC, then pushes them to R2. |
| `make dvc-push` | Pushes the recorded dataset to R2, without recording changes. |
| `make help` | Lists every command. |

## Project Structure

```
src/
  melon/
    cli.py          The main script, started by `make run`.
    melon.ipynb     The same process as a notebook, shown step by step.
    nn/             The layers of the neural network.
    train/          Batching, the training loop and metrics.
    utils/imgpp/    Image preprocessing.
tests/              Tests.
scripts/            The scripts behind the make commands.
melon.cfg           Project details, dependencies and tool settings.
NOTES.md            Notes on how neural networks work.
```

## Roadmap

- [ ] Build the network and train it on handwritten digits. Digits are known to work, so a failure points to the code and not the data.
- [ ] Collect and label photos of melons in different sizes, types and colors, along with other fruits.
- [ ] Preprocess every image to a single fixed size.
- [ ] Retrain and tune the network to tell melons from other fruits.
- [ ] Add color pigment, health and the other metrics.

## License

Melon uses the [MIT for Laurier Students License (MITL-1.0)](./LICENSE). It grants rights only to registered Wilfrid Laurier University students, with an exception for staff reviewing coursework. The license is not issued or endorsed by the university.
