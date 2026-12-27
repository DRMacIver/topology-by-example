---
name: Lindelöf products and the closed extension
kind: transfer
operator: closed-extension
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
  ⟨fun h ↦ TopologyByExample.ClosedExtension.productAgreement.alster.mp h,
  fun h ↦ TopologyByExample.ClosedExtension.productAgreement.alster.mpr h,
  fun h ↦ TopologyByExample.ClosedExtension.productAgreement.productive.mp h,
  fun h ↦ TopologyByExample.ClosedExtension.productAgreement.productive.mpr h,
  fun h ↦ TopologyByExample.ClosedExtension.productAgreement.powerful.mp h,
  fun h ↦ TopologyByExample.ClosedExtension.productAgreement.powerful.mpr h,
  fun h ↦ TopologyByExample.ClosedExtension.productAgreement.square.mp h,
  fun h ↦ TopologyByExample.ClosedExtension.productAgreement.square.mpr h⟩
status: lean
lean: TopologyByExample.ClosedExtension.productAgreement
---
## Statement

A space $X$ and its [closed extension](../operators/closed-extension.md)
agree on each of the [four covering conditions](lindelof-products-proper-surjections.md)
of being Alster, being productively Lindelöf, being powerfully Lindelöf,
and having a Lindelöf square.

## Proof

The original copy is closed. If $X$ is nonempty, every original
point belongs to the closure of the added point. Apply the
[specialization criterion](lindelof-products-specialization.md).
For empty $X$ both spaces are compact, so [both are Alster](sigma-compact-implies-alster.md)
and have [Lindelöf countable powers](alster-implies-powerfully-lindelof.md),
[Lindelöf squares](omega-lindelof-implies-lindelof-square.md)
and [productive Lindelöfness](alster-implies-productively-lindelof.md). $\blacksquare$
