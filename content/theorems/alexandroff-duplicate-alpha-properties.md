---
name: The $\alpha$-properties of the Alexandroff duplicate
kind: transfer
operator: alexandroff-duplicate
clauses:
  - [~arg1.alpha-1, result.alpha-1]
  - [~result.alpha-1, arg1.alpha-1]
  - [~arg1.alpha-1-5, result.alpha-1-5]
  - [~result.alpha-1-5, arg1.alpha-1-5]
  - [~arg1.alpha-2, result.alpha-2]
  - [~result.alpha-2, arg1.alpha-2]
  - [~arg1.alpha-3, result.alpha-3]
  - [~result.alpha-3, arg1.alpha-3]
  - [~arg1.alpha-4, result.alpha-4]
  - [~result.alpha-4, arg1.alpha-4]
lean_proof: >-
  ⟨(TopologyByExample.AlexandroffDuplicate.selection_alpha (k := .one)).mpr,
  (TopologyByExample.AlexandroffDuplicate.selection_alpha (k := .one)).mp,
  (TopologyByExample.AlexandroffDuplicate.selection_alpha (k := .half)).mpr,
  (TopologyByExample.AlexandroffDuplicate.selection_alpha (k := .half)).mp,
  (TopologyByExample.AlexandroffDuplicate.selection_alpha (k := .two)).mpr,
  (TopologyByExample.AlexandroffDuplicate.selection_alpha (k := .two)).mp,
  (TopologyByExample.AlexandroffDuplicate.selection_alpha (k := .three)).mpr,
  (TopologyByExample.AlexandroffDuplicate.selection_alpha (k := .three)).mp,
  (TopologyByExample.AlexandroffDuplicate.selection_alpha (k := .four)).mpr,
  (TopologyByExample.AlexandroffDuplicate.selection_alpha (k := .four)).mp⟩
status: lean
lean: TopologyByExample.AlexandroffDuplicate.selection_alpha
---
## Statement

For each of [$\alpha_1$](../properties/alpha-1.md), [$\alpha_{1.5}$](../properties/alpha-1-5.md),
[$\alpha_2$](../properties/alpha-2.md), [$\alpha_3$](../properties/alpha-3.md)
and [$\alpha_4$](../properties/alpha-4.md),
the [Alexandroff duplicate](../operators/alexandroff-duplicate.md) of $X$
has the property if and only if $X$ does.

## Proof

The inner copy is a [subspace](alpha-properties-hereditary.md).
For the converse, no infinite set converges to an isolated outer point.
A set converges to the inner point over $x$ precisely when its projection
converges to $x$. One direction uses continuity of the projection.
For the other, an inner neighbourhood contains both copies of a neighbourhood
of $x$ apart from finitely many outer points, and the fibres are finite.

Suppose the countably infinite sets $S_n$ converge to the inner point over $x$.
Except for $\alpha_{1.5}$, apply the property at $x$ to their projections,
which are still countably infinite. Take all points of $\bigcup_n S_n$
projecting into the resulting set. This gives a convergent countably infinite
set. Any required nonempty or infinite intersections lift, and finite
remainders lift to finite remainders.

For $\alpha_{1.5}$ the $S_n$ are pairwise disjoint. Project just their inner
parts to preserve disjointness. If infinitely many of these parts are finite,
keep their indices and take the empty set. Otherwise use $\alpha_{1.5}$ on
the infinite parts. Either way there is a set converging to $x$ that contains
all but finitely many points of each projected inner part on an infinite
set of indices. Repeat for the outer parts on these indices. The union of
the two resulting sets still converges to $x$. Lifting as before gives finite
remainders in both layers for infinitely many $n$. $\blacksquare$
