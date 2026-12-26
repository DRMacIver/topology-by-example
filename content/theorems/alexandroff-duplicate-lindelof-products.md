---
name: Lindelöf products and the Alexandroff duplicate
kind: transfer
operator: alexandroff-duplicate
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
  ⟨fun h ↦ TopologyByExample.AlexandroffDuplicate.productAgreement.alster.mp h,
  fun h ↦ TopologyByExample.AlexandroffDuplicate.productAgreement.alster.mpr h,
  fun h ↦ TopologyByExample.AlexandroffDuplicate.productAgreement.productive.mp h,
  fun h ↦ TopologyByExample.AlexandroffDuplicate.productAgreement.productive.mpr h,
  fun h ↦ TopologyByExample.AlexandroffDuplicate.productAgreement.powerful.mp h,
  fun h ↦ TopologyByExample.AlexandroffDuplicate.productAgreement.powerful.mpr h,
  fun h ↦ TopologyByExample.AlexandroffDuplicate.productAgreement.square.mp h,
  fun h ↦ TopologyByExample.AlexandroffDuplicate.productAgreement.square.mpr h⟩
status: lean
lean: TopologyByExample.AlexandroffDuplicate.productAgreement
---
## Statement

A space $X$ and its [Alexandroff duplicate](../operators/alexandroff-duplicate.md)
agree on each of the [four covering conditions](lindelof-products-proper-surjections.md)
of being Alster, being productively Lindelöf, being powerfully Lindelöf,
and having a Lindelöf square.

## Proof

The inner copy of $X$ is closed, and each outer point is labelled
by its projection onto $X$. Every open neighbourhood of an inner point
contains all points over a neighbourhood of its projection except possibly
finitely many outer points. Apply the
[finite exception criterion](lindelof-products-adding-leaves.md). $\blacksquare$
