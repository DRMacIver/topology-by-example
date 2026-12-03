---
name: Uniform-height cones over nonempty spaces are not strongly connected
kind: transfer
operator: uniform-cone
clauses:
- - ~result.strongly-connected
conditions:
- arg1.nonempty
lean: TopologyByExample.UniformCone.not_stronglyConnectedSpace
status: lean
---
## Statement

The [uniform-height cone](../operators/uniform-cone.md) over a nonempty space is
[not strongly connected](../properties/strongly-connected.md).

## Proof

Because $X$ is nonempty, choose a point $x \in X$. The continuous height function $h : C_u(X) \to \mathbb{R}$ satisfies $h(v) = 0$ at the apex and $h(x, 1) = 1$, so it is nonconstant. $\blacksquare$

Nonemptiness is needed: when $X$ is empty, $C_u(\emptyset) = \{v\}$ is a one-point space and is strongly connected.
