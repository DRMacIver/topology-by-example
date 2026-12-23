---
name: Finitely many open sets
aliases: []
role: secondary
cross_ids:
  pi-base: P000245
lean: Finite (TopologicalSpace.Opens X)
lean_invariant: TopologyByExample.FiniteOpens.invariant
forms:
  noun: finitely many open sets
  predicate: has finitely many open sets
  negation: does not have finitely many open sets
  plural: have finitely many open sets
  plural_negation: do not have finitely many open sets
---
## Definition

A space has **finitely many open sets** if its topology is a finite collection of sets.

## Motivation

A space with finitely many open sets may be infinite, but it behaves like a [finite](../theorems/finite-implies-finitely-many-open-sets.md) one: its points fall into finitely many classes of topologically indistinguishable points. Every [indiscrete](../theorems/indiscrete-implies-finitely-many-open-sets.md) space is an example. Such a space is both [Noetherian](../theorems/finitely-many-open-sets-implies-noetherian.md) and [Artinian](../theorems/finitely-many-open-sets-implies-artinian.md), and if it is [T₀](t0.md) it is [finite](../theorems/finitely-many-open-sets-t0-implies-finite.md).
