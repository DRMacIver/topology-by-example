---
name: Lindelöf products and the double-power-continuum indiscrete product
kind: transfer
operator: indiscrete-super-prod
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
  ⟨fun h ↦ TopologyByExample.LindelofProductAgreement.prod_indiscrete.alster.mp h,
  fun h ↦ TopologyByExample.LindelofProductAgreement.prod_indiscrete.alster.mpr h,
  fun h ↦ TopologyByExample.LindelofProductAgreement.prod_indiscrete.productive.mp h,
  fun h ↦ TopologyByExample.LindelofProductAgreement.prod_indiscrete.productive.mpr h,
  fun h ↦ TopologyByExample.LindelofProductAgreement.prod_indiscrete.powerful.mp h,
  fun h ↦ TopologyByExample.LindelofProductAgreement.prod_indiscrete.powerful.mpr h,
  fun h ↦ TopologyByExample.LindelofProductAgreement.prod_indiscrete.square.mp h,
  fun h ↦ TopologyByExample.LindelofProductAgreement.prod_indiscrete.square.mpr h⟩
status: lean
lean: TopologyByExample.LindelofProductAgreement.prod_indiscrete
---
## Statement

A space $X$ and its [double-power-continuum indiscrete product](../operators/indiscrete-super-prod.md)
agree on each of the [four covering conditions](lindelof-products-proper-surjections.md)
of being Alster, being productively Lindelöf, being powerfully Lindelöf,
and having a Lindelöf square.

## Proof

The projection onto $X$ is surjective. Every nonempty basic open
rectangle uses the whole indiscrete factor, so every open set is the
preimage of an open set of $X$. Apply the
[inducing surjection theorem](lindelof-products-inducing-surjections.md). $\blacksquare$
