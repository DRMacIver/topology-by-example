---
name: Uniform-height cones over nonempty spaces are not biconnected
kind: transfer
operator: uniform-cone
clauses:
  - [~result.biconnected]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.UniformCone.not_biconnectedSpace
---
## Statement

The [uniform-height cone](../operators/uniform-cone.md) $C_u(X)$ over a nonempty space $X$ is [not biconnected](../properties/biconnected.md).

## Proof

Choose $x \in X$. Along the spine of $x$, the images of $[0, 1/3]$ and $[2/3, 1]$ are disjoint connected subsets of $C_u(X)$, each containing at least two points. A biconnected space cannot contain two disjoint nondegenerate connected subsets, so $C_u(X)$ is not biconnected. $\blacksquare$

Nonemptiness is needed: when $X$ is empty, $C_u(\emptyset)$ is a one-point space and is biconnected.
