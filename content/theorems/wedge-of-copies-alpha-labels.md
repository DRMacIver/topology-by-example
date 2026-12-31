---
name: 'The space of labels inherits the $\alpha$-properties of a wedge of copies'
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
Each of [$\alpha_1$](../properties/alpha-1.md),
[$\alpha_{1.5}$](../properties/alpha-1-5.md),
[$\alpha_2$](../properties/alpha-2.md), [$\alpha_3$](../properties/alpha-3.md)
and [$\alpha_4$](../properties/alpha-4.md)
passes from the [wedge of copies](../operators/wedge-of-copies.md)
$X\bowtie L$ to $L$.

## Proof

Choose a point $x$ of $X$ other than the base point $x_0$. Off the
vertex the wedge is the open product $(X\setminus\{x_0\})\times L$,
so the slice over $x$ is a copy of $L$. Apply
[heredity](alpha-properties-hereditary.md).
$\blacksquare$
