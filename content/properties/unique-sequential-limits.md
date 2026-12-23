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

Having unique sequential limits is the weakest standard separation axiom that
makes sequential convergence unambiguous. In
[first countable](first-countable.md) spaces it coincides with being
[Hausdorff](t2.md), while in general spaces it separates uniqueness of
sequential limits from the full Hausdorff condition and from the
[KC](kc-space.md) property.
