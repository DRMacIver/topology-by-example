---
name: The interval presentation
status: lean
lean: TopologyByExample.NestedIntervalContinuum.intervalHomeomorph
order: 1
---
## Statement

The product $N \times Y$ is homeomorphic to $(0, 1)$ with the nested interval topology (whose open sets are $\emptyset$, $(0, 1)$, and $(0, 1 - 1/n)$ for integers $n \ge 2$).

## Proof

The [block decomposition](../../nested-interval/results/interval-description.md) identifies $(0, 1)$ with the nested interval topology with $N \times Z$, where $Z$ is the interval $(0, 1)$ with the indiscrete topology. Since $(0, 1)$ and $\mathbb{R}$ have the same cardinality $\mathfrak{c}$, choose a bijection $\varphi : (0, 1) \to \mathbb{R}$. With the indiscrete topologies on both $Z$ and $Y$, both $\varphi$ and $\varphi^{-1}$ are continuous, so $\varphi : Z \to Y$ is a homeomorphism. Taking its product with the identity on $N$ yields a homeomorphism from $N \times Z$ to $N \times Y$, and composing with the block decomposition gives the required homeomorphism. $\blacksquare$
