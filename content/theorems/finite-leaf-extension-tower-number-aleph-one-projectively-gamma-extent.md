---
name: Countable extent of the private sequence extension under $\mathfrak t=\aleph_1$
kind: transfer
operator: finite-leaf-extension
clauses:
  - [~result.projectively-gamma, result.countable-extent]
axioms: [tower-number-aleph-one]
lean_proof: >-
  fun h ↦ (TopologyByExample.FiniteLeafExtension.sections X).extent TopologyByExample.Projectively.gamma_stable h
  (fun hD ↦ TopologyByExample.ProjectivelyGamma.countable_of_discrete a1 hD)
status: lean
lean: TopologyByExample.Projectively.IsolatedRetraction.extent
---
## Statement

Assume the [tower number](../axioms/tower-number-aleph-one.md) is $\aleph_1$.
If the [private sequence extension](../operators/finite-leaf-extension.md) $E=L(X)$ is
[projectively γ](../properties/projectively-gamma.md), then it has
[countable extent](../properties/countable-extent.md).

## Proof

By the [extension theorem](finite-leaf-extension-projective-selection.md),
every closed discrete subspace of $E$ is projectively γ. Under
the stated assumption each such subspace is
[countable](tower-number-aleph-one-projectively-gamma-discrete-implies-countable.md). $\blacksquare$
