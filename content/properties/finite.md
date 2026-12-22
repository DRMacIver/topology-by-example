---
name: Finite
aliases: []
role: secondary
cross_ids:
  pi-base: P000078
lean: Finite X
lean_invariant: TopologyByExample.Homeomorph.finite_iff
forms:
  adjective: finite
  predicate: is finite
  negation: is not finite
  plural: are finite
  plural_negation: are not finite
---
## Definition

A space $X$ is **finite** if its underlying set is finite.

## Motivation

Finite topological spaces are the simplest testing ground for separation axioms and order-theoretic topology, because they correspond bijectively to finite preorders (and, when [T₀](t0.md), to finite posets). Every finite space is [compact](compact.md), [Alexandrov](alexandrov.md), and has [finitely many open sets](finitely-many-open-sets.md), while adding the [T₁](t1.md) axiom forces the topology to be [discrete](discrete.md). Consequently, non-discrete finite spaces are a primary source of counterexamples for weak separation properties below T₁.
