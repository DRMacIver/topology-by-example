---
name: Lindelöf products and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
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
  ⟨fun h ↦ TopologyByExample.LindelofProductAgreement.quotient.alster.mp h,
  fun h ↦ TopologyByExample.LindelofProductAgreement.quotient.alster.mpr h,
  fun h ↦ TopologyByExample.LindelofProductAgreement.quotient.productive.mp h,
  fun h ↦ TopologyByExample.LindelofProductAgreement.quotient.productive.mpr h,
  fun h ↦ TopologyByExample.LindelofProductAgreement.quotient.powerful.mp h,
  fun h ↦ TopologyByExample.LindelofProductAgreement.quotient.powerful.mpr h,
  fun h ↦ TopologyByExample.LindelofProductAgreement.quotient.square.mp h,
  fun h ↦ TopologyByExample.LindelofProductAgreement.quotient.square.mpr h⟩
status: lean
lean: TopologyByExample.LindelofProductAgreement.quotient
---
## Statement

A space $X$ and its [Kolmogorov quotient](../operators/kolmogorov-quotient.md)
agree on each of the [four covering conditions](lindelof-products-proper-surjections.md)
of being Alster, being productively Lindelöf, being powerfully Lindelöf,
and having a Lindelöf square.

## Proof

The quotient map is onto. Every open set of $X$ is saturated for
topological indistinguishability, so it is the preimage of an open set in
the quotient. Apply the [inducing surjection theorem](lindelof-products-inducing-surjections.md). $\blacksquare$
