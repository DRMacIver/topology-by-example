---
name: Lindelöf products and the private extension
kind: transfer
operator: private-extension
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
  ⟨fun h ↦ TopologyByExample.PrivateExtension.productAgreement.alster.mp h,
  fun h ↦ TopologyByExample.PrivateExtension.productAgreement.alster.mpr h,
  fun h ↦ TopologyByExample.PrivateExtension.productAgreement.productive.mp h,
  fun h ↦ TopologyByExample.PrivateExtension.productAgreement.productive.mpr h,
  fun h ↦ TopologyByExample.PrivateExtension.productAgreement.powerful.mp h,
  fun h ↦ TopologyByExample.PrivateExtension.productAgreement.powerful.mpr h,
  fun h ↦ TopologyByExample.PrivateExtension.productAgreement.square.mp h,
  fun h ↦ TopologyByExample.PrivateExtension.productAgreement.square.mpr h⟩
status: lean
lean: TopologyByExample.PrivateExtension.productAgreement
---
## Statement

A space $X$ and its [private extension](../operators/private-extension.md)
agree on each of the [four covering conditions](lindelof-products-proper-surjections.md)
of being Alster, being productively Lindelöf, being powerfully Lindelöf,
and having a Lindelöf square.

## Proof

The projection collapsing the two leaves over each point onto that
point is continuous, since the inverse image of an open set adjoins
both leaves over each point in it. The original copy gives a continuous
section. Each leaf has its owner in its closure, so the projection is
[proper](proper-specializing-section.md). Apply the
[proper surjection theorem](lindelof-products-proper-surjections.md). $\blacksquare$
