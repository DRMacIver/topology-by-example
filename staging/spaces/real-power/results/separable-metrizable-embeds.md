---
name: Every separable metrizable space embeds in it
status: lean
lean: TopologyByExample.RealPower.exists_isEmbedding
order: 1
---
## Statement

Every separable metrizable space $X$ is homeomorphic to a subspace of
$\mathbb{R}^{\mathbb{N}}$: there is an embedding $X \to \mathbb{R}^{\mathbb{N}}$.

## Proof

There is an [embedding $f$ of $X$ in the Hilbert cube $I^{\mathbb{N}}$](../../hilbert-cube/results/separable-metrizable-embeds.md).
The inclusion $j : I \to \mathbb{R}$ is an embedding, so the map
$J : I^{\mathbb{N}} \to \mathbb{R}^{\mathbb{N}}$ applying $j$ in each coordinate
is an embedding: it is injective and continuous, and the basic open sets
$\{x : |x_k - y_k| < \varepsilon \text{ for } k < n\}$ of $I^{\mathbb{N}}$ are the
preimages of the corresponding sets of $\mathbb{R}^{\mathbb{N}}$. The composite
$J \circ f$ is an embedding of $X$ in $\mathbb{R}^{\mathbb{N}}$. $\blacksquare$
