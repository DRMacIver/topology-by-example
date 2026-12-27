---
name: "Isolated points in Δ-spaces of second category"
kind: implication
hypotheses: [t0, countable-pi-character, delta-set-space, second-category]
conclusion: has-isolated-point
status: lean
lean: TopologyByExample.DeltaSetSpace.isolated
---
## Statement

A [$T_0$](../properties/t0.md) [Δ-space](../properties/delta-set-space.md)
of [countable π-character](../properties/countable-pi-character.md)
and [second category](../properties/second-category.md) has an
[isolated point](../properties/has-isolated-point.md).

## Proof

Suppose there are no isolated points.
The space is [$T_D$](delta-set-space-t0-imply-t-d.md), so
[every dense subspace is crowded](t-d-dense-crowded.md).
It also has countable π-character, since a local π-base
at a point restricts to one in a dense subspace containing the point.

Thus every dense subspace [splits into two disjoint dense sets](countable-pi-character-crowded-implies-resolvable.md).
Start with the whole space and keep splitting the second
piece. The first pieces $D_0,D_1,\dots$ are pairwise disjoint
and dense in the original space.

The tails $\bigcup_{m\ge n}D_m$ decrease to the empty set.
Expand them to open sets $U_n$ with empty intersection.
Each $U_n$ is dense, so the complements are countably many
nowhere dense sets covering the whole space, a contradiction. $\blacksquare$
