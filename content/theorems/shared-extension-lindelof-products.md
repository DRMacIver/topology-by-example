---
name: Lindelöf products and the shared extension
kind: transfer
operator: shared-extension
clauses:
  - [~result.alster, arg1.alster]
  - [~arg1.alster, result.alster]
  - [~result.productively-lindelof, arg1.productively-lindelof]
  - [~arg1.productively-lindelof, result.productively-lindelof]
  - [~result.powerfully-lindelof, arg1.powerfully-lindelof]
  - [~arg1.powerfully-lindelof, result.powerfully-lindelof]
  - [~result.lindelof-square, arg1.lindelof-square]
  - [~arg1.lindelof-square, result.lindelof-square]
lean_proof: >-
  ⟨fun h ↦ TopologyByExample.SharedExtension.productAgreement.alster.mp h,
  fun h ↦ TopologyByExample.SharedExtension.productAgreement.alster.mpr h,
  fun h ↦ TopologyByExample.SharedExtension.productAgreement.productive.mp h,
  fun h ↦ TopologyByExample.SharedExtension.productAgreement.productive.mpr h,
  fun h ↦ TopologyByExample.SharedExtension.productAgreement.powerful.mp h,
  fun h ↦ TopologyByExample.SharedExtension.productAgreement.powerful.mpr h,
  fun h ↦ TopologyByExample.SharedExtension.productAgreement.square.mp h,
  fun h ↦ TopologyByExample.SharedExtension.productAgreement.square.mpr h⟩
status: lean
lean: TopologyByExample.SharedExtension.productAgreement
---
## Statement

A space $X$ and its [shared extension](../operators/shared-extension.md)
agree on each of the [four covering conditions](lindelof-products-proper-surjections.md)
of being Alster, being productively Lindelöf, being powerfully Lindelöf,
and having a Lindelöf square.

## Proof

The original copy is closed. Each private leaf has its owner in its
closure, and each shared point has every original point in its closure.
When $X$ is nonempty use the
[specialization criterion](lindelof-products-specialization.md).
For empty $X$ both spaces are countable, so [both are Alster](sigma-compact-implies-alster.md)
and have [Lindelöf countable powers](alster-implies-powerfully-lindelof.md),
[Lindelöf squares](omega-lindelof-implies-lindelof-square.md)
and [productive Lindelöfness](alster-implies-productively-lindelof.md). $\blacksquare$
