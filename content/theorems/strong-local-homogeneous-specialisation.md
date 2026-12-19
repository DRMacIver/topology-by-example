---
name: "Strict specialisation and local path connectedness in homogeneous spaces"
kind: implication
hypotheses: [strongly-locally-homogeneous, homogeneous, ~r0]
conclusion: locally-path-connected
status: lean
lean: TopologyByExample.StrongLocalPaths.of_not_r0
---
## Statement

Let $X$ be [homogeneous](../properties/homogeneous.md) and
[strongly locally homogeneous](../properties/strongly-locally-homogeneous.md).
If the [R₀ axiom](../properties/r0.md) fails, $X$ is
[locally path connected](../properties/locally-path-connected.md).

## Proof

Choose $x,y$ with $y\in\overline{\{x\}}$ but
$x\notin\overline{\{y\}}$. These points are distinguishable.
There is a path equal to $x$ on $[0,1)$ and to $y$ at $1$.
It is continuous since every open set containing $y$ contains $x$.
Apply the [criterion for a path between distinguishable points](strong-local-distinguishable-path.md). $\blacksquare$
