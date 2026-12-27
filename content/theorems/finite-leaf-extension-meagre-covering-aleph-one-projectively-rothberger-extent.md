---
name: Countable extent of the private sequence extension under $\operatorname{cov}(\mathcal M)=\aleph_1$
kind: transfer
operator: finite-leaf-extension
clauses:
  - [~result.projectively-rothberger, result.countable-extent]
axioms: [meagre-covering-aleph-one]
lean_proof: >-
  fun h ↦ (TopologyByExample.FiniteLeafExtension.sections X).extent TopologyByExample.Projectively.rothberger_stable h
  (fun hD ↦ TopologyByExample.ProjectivelyRothberger.countable_of_discrete a1 hD)
status: lean
lean: TopologyByExample.Projectively.IsolatedRetraction.extent
---
## Statement

Assume the [meagre covering number](../axioms/meagre-covering-aleph-one.md) is $\aleph_1$.
If the [private sequence extension](../operators/finite-leaf-extension.md) $E=L(X)$ is
[projectively Rothberger](../properties/projectively-rothberger.md), then it has
[countable extent](../properties/countable-extent.md).

## Proof

By the [extension theorem](finite-leaf-extension-projective-selection.md),
every closed discrete subspace of $E$ is projectively Rothberger. Under
the stated assumption each such subspace is
[countable](meagre-covering-aleph-one-projectively-rothberger-discrete-implies-countable.md). $\blacksquare$
