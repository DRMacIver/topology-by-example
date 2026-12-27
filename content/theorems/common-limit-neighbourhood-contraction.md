---
name: Contracting subspaces with nonempty interior by a common limiting curve
kind: general
concerns: {properties: [contractible, locally-contractible]}
status: lean
lean: TopologyByExample.CommonLimit.contractible_of_interior
---
## Statement

Suppose there is a continuous curve $g:\mathbb R\to X$ converging
to every point of $X$ as its argument tends to $+\infty$.
Every subspace of $X$ with nonempty interior is
[contractible](../properties/contractible.md).

## Proof

Let $S$ be such a subspace. Convergence to any point of its
interior gives $T$ with $g([T,\infty))\subseteq S$.
The curve $s\mapsto g(\max\{s,T\})$ is continuous as a map
into $S$ and converges to every point of $S$ in the subspace
topology. Apply the [map contraction](common-limit-map-contraction.md)
to the identity on $S$. $\blacksquare$
