---
name: The $T_D$ points
status: lean
lean: TopologyByExample.ConnectedBabelCube.isLocallyClosed_singleton_iff
order: 15
---
## Statement

For a point $x \in \mathcal{C}$, the singleton $\{x\}$ is locally closed if and only if, for all
but finitely many $X \in \mathcal{K}$, the coordinate $x_X$ is a closed point of $X$.

A set is *locally closed* if it is the intersection of an open set and a closed set.

## Proof

The proof of [the same characterisation for the Babel cube](../../babel-cube/results/td-points.md)
uses only that the space is a product of finite T₀ spaces, so it applies to $\mathcal{C}$.
$\blacksquare$
