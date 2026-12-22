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

Every [Hausdorff](t2.md) space has closed retracts, and every space with closed retracts is [T₁](t1.md), so the property sits strictly between these two separation axioms. It captures a natural topological consequence of Hausdorffness that is used in retraction theory and helps separate weak Hausdorff-like axioms from one another.
