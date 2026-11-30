---
name: If a one-point compactification is locally path connected, so is the space
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.locally-path-connected, arg1.locally-path-connected]
status: lean
lean: TopologyByExample.locallyPathConnectedSpace_of_onePoint
lean_proof: "fun _ ↦ TopologyByExample.locallyPathConnectedSpace_of_onePoint"
---
## Statement

If $X^*$ is [locally path connected](../properties/locally-path-connected.md), then
so is $X$.

## Proof

The space $X$ is an open subspace of $X^*$. Let $x \in X$ and let $N \subseteq X$
be a neighbourhood of $x$ in $X$. Since $X$ is open in $X^*$, $N$ is a
neighbourhood of $x$ in $X^*$, so it contains a path connected neighbourhood $M$ of
$x$ in $X^*$. Then $M \subseteq N \subseteq X$, so $M$ is a neighbourhood of $x$ in
$X$, and it is path connected in $X$, since a map from $[0, 1]$ with values in $X$
is continuous into $X$ exactly when it is continuous into $X^*$. $\blacksquare$
