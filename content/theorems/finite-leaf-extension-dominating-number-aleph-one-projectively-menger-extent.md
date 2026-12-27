---
name: Countable extent of the private sequence extension under $\mathfrak d=\aleph_1$
kind: transfer
operator: finite-leaf-extension
clauses:
  - [~result.projectively-menger, result.countable-extent]
axioms: [dominating-number-aleph-one]
lean_proof: >-
  fun h ↦ (TopologyByExample.FiniteLeafExtension.sections X).extent TopologyByExample.Projectively.menger_stable h
  (fun hD ↦ TopologyByExample.ProjectivelyMenger.countable_of_discrete a1 hD)
status: lean
lean: TopologyByExample.Projectively.IsolatedRetraction.extent
---
## Statement

Assume the [dominating number](../axioms/dominating-number-aleph-one.md) is $\aleph_1$.
If the [private sequence extension](../operators/finite-leaf-extension.md) $E=L(X)$ is
[projectively Menger](../properties/projectively-menger.md), then it has
[countable extent](../properties/countable-extent.md).

## Proof

By the [extension theorem](finite-leaf-extension-projective-selection.md),
every closed discrete subspace of $E$ is projectively Menger. Under
the stated assumption each such subspace is
[countable](dominating-number-aleph-one-projectively-menger-discrete-implies-countable.md). $\blacksquare$
