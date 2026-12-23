---
name: Unique sequential limits
aliases: [US, sequentially Hausdorff, semi-Hausdorff]
cross_ids:
  pi-base: P000099
lean: TopologyByExample.UniqueSequentialLimitsSpace X
lean_invariant: TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff
forms:
  noun: unique sequential limits
  predicate: has unique sequential limits
  negation: does not have unique sequential limits
  plural: have unique sequential limits
  plural_negation: do not have unique sequential limits
---
## Definition

A topological space $X$ **has unique sequential limits** (or is a *US* space) if
every sequence in $X$ converges to at most one point: whenever $(x_n)_{n \in \mathbb{N}}$
converges to both $x$ and $y$, we have $x = y$.

This separation condition lies strictly between [T₁](t1.md) and [KC](kc-space.md),
and hence between [T₁](t1.md) and [Hausdorff](t2.md).

## Motivation

This property keeps one consequence of the [Hausdorff](t2.md) axiom, that a convergent sequence has only one limit. It implies [T₁](../theorems/unique-sequential-limits-implies-t1.md), and it is implied by the [KC](../theorems/kc-implies-unique-sequential-limits.md) property. For [first countable](../theorems/first-countable-unique-sequential-limits-implies-t2.md) spaces it is equivalent to the Hausdorff axiom, but in general it is weaker: the [cocountable topology on the reals](../spaces/cocountable-reals/index.md) has unique sequential limits but is not Hausdorff.
