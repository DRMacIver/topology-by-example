---
name: "Preserving a closed subspace inside an arc-connected subspace of the same size"
kind: general
concerns:
  properties: [arc-connected, cardinality-c]
status: lean
lean: TopologyByExample.ArcConnectedSpace.exists_closed_hull
---
## Statement

Suppose $f:Y\to X$ is a closed embedding,
$|Y|\ge\mathfrak c$ and $X$ is [arc-connected](../properties/arc-connected.md).
There is an arc-connected subspace $S\subseteq X$ of size $|Y|$
containing $f(Y)$ such that $f:Y\to S$ is still a closed embedding.

## Proof

Apply the [arc-connected hull theorem](arc-connected-hull.md) to
$f(Y)$ with $\kappa=|Y|$. The copy of $Y$ supplies the reverse
cardinal inequality, and is closed in every subspace containing it. $\blacksquare$
