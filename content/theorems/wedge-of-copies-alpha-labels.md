---
name: 'The $\alpha$-properties of the labels in a wedge of copies'
kind: transfer
operator: wedge-of-copies
clauses:
  - [~arg1.t1, ~result.alpha-1, arg2.alpha-1]
  - [~arg1.t1, ~result.alpha-1-5, arg2.alpha-1-5]
  - [~arg1.t1, ~result.alpha-2, arg2.alpha-2]
  - [~arg1.t1, ~result.alpha-3, arg2.alpha-3]
  - [~arg1.t1, ~result.alpha-4, arg2.alpha-4]
conditions: [arg1.nontrivial]
status: lean
lean: TopologyByExample.Alpha.of_copies_right
lean_proof: >-
  ⟨fun h ↦ TopologyByExample.Alpha.of_copies_right (k := .one),
   fun h ↦ TopologyByExample.Alpha.of_copies_right (k := .half),
   fun h ↦ TopologyByExample.Alpha.of_copies_right (k := .two),
   fun h ↦ TopologyByExample.Alpha.of_copies_right (k := .three),
   fun h ↦ TopologyByExample.Alpha.of_copies_right (k := .four)⟩
---
## Statement

Let $X$ be a [$T_1$ space](../properties/t1.md) with at least two points.
If the [wedge of copies](../operators/wedge-of-copies.md) $X\bowtie L$
has $\alpha_k$, then so does $L$, for $k=1,1.5,2,3,4$.

## Proof

Choose a point $x$ of $X$ other than the base point $x_0$. Off the
vertex the wedge is the open product $(X\setminus\{x_0\})\times L$,
so the slice over $x$ is a copy of $L$. Apply
[heredity](alpha-properties-hereditary.md).
$\blacksquare$
