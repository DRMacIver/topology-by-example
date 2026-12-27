---
name: Countable extent of the Alexandroff duplicate under $\mathfrak b=\aleph_1$
kind: transfer
operator: alexandroff-duplicate
clauses:
  - [~result.projectively-hurewicz, result.countable-extent]
axioms: [bounding-number-aleph-one]
lean_proof: >-
  fun h ↦ (TopologyByExample.AlexandroffDuplicate.sections X).extent TopologyByExample.Projectively.hurewicz_stable h
  (fun hD ↦ TopologyByExample.ProjectivelyHurewicz.countable_of_discrete a1 hD)
status: lean
lean: TopologyByExample.Projectively.IsolatedRetraction.extent
---
## Statement

Assume the [bounding number](../axioms/bounding-number-aleph-one.md) is $\aleph_1$.
If the [Alexandroff duplicate](../operators/alexandroff-duplicate.md) $E=D(X)$ is
[projectively Hurewicz](../properties/projectively-hurewicz.md), then it has
[countable extent](../properties/countable-extent.md).

## Proof

By the [extension theorem](alexandroff-duplicate-projective-selection.md),
every closed discrete subspace of $E$ is projectively Hurewicz. Under
the stated assumption each such subspace is
[countable](bounding-number-aleph-one-projectively-hurewicz-discrete-implies-countable.md). $\blacksquare$
