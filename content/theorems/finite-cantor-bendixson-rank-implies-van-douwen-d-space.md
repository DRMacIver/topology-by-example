---
name: 'Finite Cantor–Bendixson rank implies the D-space property'
kind: implication
hypotheses: [finite-cantor-bendixson-rank]
conclusion: van-douwen-d-space
status: lean
lean: TopologyByExample.VanDouwenDSpace.of_finite_rank
---
## Statement

Every space of [finite Cantor–Bendixson rank](../properties/finite-cantor-bendixson-rank.md)
is a [D-space](../properties/van-douwen-d-space.md) in the sense of van Douwen.

## Proof

The empty space is a D-space. Each derivative is a closed subspace
of the preceding one and contains all its nonisolated points.
Starting at the first empty derivative, [extend the D-space property
across the isolated points](van-douwen-d-space-from-closed-subspace.md)
at each step back to the original space. $\blacksquare$
