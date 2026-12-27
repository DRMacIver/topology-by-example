---
name: Countable extent of the private sequence extension under $\mathfrak b=\aleph_1$
kind: transfer
operator: finite-leaf-extension
clauses:
  - [~result.projectively-hurewicz, result.countable-extent]
axioms: [bounding-number-aleph-one]
lean_proof: >-
  fun h ↦ (TopologyByExample.FiniteLeafExtension.sections X).extent TopologyByExample.Projectively.hurewicz_stable h
  (fun hD ↦ TopologyByExample.ProjectivelyHurewicz.countable_of_discrete a1 hD)
status: lean
lean: TopologyByExample.Projectively.IsolatedRetraction.extent
---
## Statement

Assume the [bounding number](../axioms/bounding-number-aleph-one.md) is $\aleph_1$.
If the [private sequence extension](../operators/finite-leaf-extension.md) $E=L(X)$ is
[projectively Hurewicz](../properties/projectively-hurewicz.md), then it has
[countable extent](../properties/countable-extent.md).

## Proof

By the [extension theorem](finite-leaf-extension-projective-selection.md),
every closed discrete subspace of $E$ is projectively Hurewicz. Under
the stated assumption each such subspace is
[countable](bounding-number-aleph-one-projectively-hurewicz-discrete-implies-countable.md). $\blacksquare$
