---
name: Closed copies in wedges with the D-space property
kind: transfer
operator: wedge-of-copies
conditions: [arg1.nontrivial, arg2.nonempty]
clauses:
  - [~arg1.t1, ~arg2.t1, ~result.van-douwen-d-space, arg1.van-douwen-d-space]
  - [~arg1.t1, ~arg2.t1, ~result.van-douwen-d-space, arg2.van-douwen-d-space]
status: lean
lean: TopologyByExample.WedgeOfCopies.dSpace_factors
lean_proof: >-
  let e := TopologyByExample.WedgeOfCopies.dSpace_factors (Y := X) (M := Y);
  ⟨fun t u h ↦ (e t u h).1, fun t u h ↦ (e t u h).2⟩
---
## Statement

Let $X$ and $L$ be [T₁](../properties/t1.md), with at least two points in $X$ and at least one in $L$. If the [wedge of copies](../operators/wedge-of-copies.md) $X\bowtie L$ is a [D-space in the sense of van Douwen](../properties/van-douwen-d-space.md), so are both factors.

## Proof

Each copy of $X$ is closed, as is each nonvertex fibre homeomorphic to $L$. The property [passes to closed subspaces](closed-subspace-van-douwen-d-space.md). $\blacksquare$
