---
name: "Circle embeddings induce homology injections in dimension at most one"
kind: general
concerns: {properties: [weak-hausdorff, dim-at-most-one], spaces: [circle]}
status: lean
lean: TopologyByExample.PolishSpaces.injective_circle_homology
---
## Statement

Let $X$ be [weak Hausdorff](../properties/weak-hausdorff.md) and of
[covering dimension at most one](../properties/dim-at-most-one.md).
Every continuous injection $f:S^1\to X$ induces injections on singular
homology in every degree over any commutative coefficient ring.

## Proof

If a class maps to zero, it already maps to zero in a
[closed compact Hausdorff subspace](compact-homology-support.md) $K$
containing the circle. Closed subspaces inherit the dimension bound.
In $K$ the map embeds $S^1$ as a closed subspace. As $K$ is normal,
the inverse on this subspace [extends](circle-extension-dimension-one.md)
to $K\to S^1$. On homology this gives a left inverse, so the class
was zero. $\blacksquare$
