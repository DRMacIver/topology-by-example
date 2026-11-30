---
name: Indiscrete spaces are path connected
kind: implication
hypotheses: [indiscrete]
conclusion: path-connected
status: lean
lean: instance
---
## Statement

Every [indiscrete](../properties/indiscrete.md) space is
[path connected](../properties/path-connected.md).

## Proof

Let $X$ be indiscrete and $x, y \in X$. Every map $\gamma : [0, 1] \to X$ is
continuous, since the preimages of the open sets $\emptyset$ and $X$ are
$\emptyset$ and $[0, 1]$. So the map with $\gamma(0) = x$ and $\gamma(t) = y$ for
$t > 0$ is a path from $x$ to $y$. $\blacksquare$
