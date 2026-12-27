---
name: Lindelöf products and the single-point indiscrete blow-up
kind: transfer
operator: single-point-blowup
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
  ⟨fun h ↦ TopologyByExample.LindelofProductAgreement.singlePoint.alster.mp h,
  fun h ↦ TopologyByExample.LindelofProductAgreement.singlePoint.alster.mpr h,
  fun h ↦ TopologyByExample.LindelofProductAgreement.singlePoint.productive.mp h,
  fun h ↦ TopologyByExample.LindelofProductAgreement.singlePoint.productive.mpr h,
  fun h ↦ TopologyByExample.LindelofProductAgreement.singlePoint.powerful.mp h,
  fun h ↦ TopologyByExample.LindelofProductAgreement.singlePoint.powerful.mpr h,
  fun h ↦ TopologyByExample.LindelofProductAgreement.singlePoint.square.mp h,
  fun h ↦ TopologyByExample.LindelofProductAgreement.singlePoint.square.mpr h⟩
status: lean
lean: TopologyByExample.LindelofProductAgreement.singlePoint
---
## Statement

A space $X$ and its [single-point indiscrete blow-up](../operators/single-point-blowup.md)
agree on each of the [four covering conditions](lindelof-products-proper-surjections.md)
of being Alster, being productively Lindelöf, being powerfully Lindelöf,
and having a Lindelöf square.

## Proof

The retraction collapsing the added fibre is onto and induces
the topology of the blow-up. Apply the
[inducing surjection theorem](lindelof-products-inducing-surjections.md). $\blacksquare$
