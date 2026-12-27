---
name: 'The Anderson–Kadec theorem for Banach spaces'
order: 33
status: lean
lean: TopologyByExample.Banach.homeomorph_realPower
---
## Statement

Every separable infinite-dimensional real [Banach space](convex-model.md)
is homeomorphic to $\mathbb R^{\mathbb N}$.

## Proof

Apply the [convex body theorem](convex-bodies.md) with both $W$ and
$A$ equal to the whole Banach space. This is an open convex set with
nonempty interior, and is the intersection of the constant sequence
of open sets equal to itself. $\blacksquare$
