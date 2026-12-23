---
name: Has closed retracts
aliases: [RC]
role: secondary
cross_ids:
  pi-base: P000101
lean: TopologyByExample.ClosedRetracts X
lean_invariant: TopologyByExample.Homeomorph.closedRetracts_iff
forms:
  noun: closed retracts
  predicate: has closed retracts
  negation: has a nonclosed retract
  plural: have closed retracts
  plural_negation: have a nonclosed retract
---
## Definition

A space $X$ **has closed retracts** if every retract of $X$ is closed.
A subset $A$ of $X$ is a *retract* if a continuous map $r : X \to X$
takes all its values in $A$ and fixes every point of $A$. Such a map,
viewed as a map into the subspace $A$, is a *retraction*.

## Motivation

In a [Hausdorff](../theorems/t2-implies-closed-retracts.md) space every retract is closed, because it is the set of points fixed by the retraction. Asking for this conclusion alone gives a separation property between Hausdorff and [T₁](../theorems/closed-retracts-implies-t1.md), and it differs from both: there is a [non-Hausdorff space with closed retracts](../spaces/cross-fan/index.md), while the [cofinite topology on the natural numbers](../spaces/cofinite-naturals/index.md) is T₁ and has a retract that is not closed.
