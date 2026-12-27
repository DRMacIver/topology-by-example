---
name: Lindelöf products and the private sequence extension
kind: transfer
operator: finite-leaf-extension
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
  ⟨fun h ↦ TopologyByExample.FiniteLeafExtension.productAgreement.alster.mp h,
  fun h ↦ TopologyByExample.FiniteLeafExtension.productAgreement.alster.mpr h,
  fun h ↦ TopologyByExample.FiniteLeafExtension.productAgreement.productive.mp h,
  fun h ↦ TopologyByExample.FiniteLeafExtension.productAgreement.productive.mpr h,
  fun h ↦ TopologyByExample.FiniteLeafExtension.productAgreement.powerful.mp h,
  fun h ↦ TopologyByExample.FiniteLeafExtension.productAgreement.powerful.mpr h,
  fun h ↦ TopologyByExample.FiniteLeafExtension.productAgreement.square.mp h,
  fun h ↦ TopologyByExample.FiniteLeafExtension.productAgreement.square.mpr h⟩
status: lean
lean: TopologyByExample.FiniteLeafExtension.productAgreement
---
## Statement

A space $X$ and its [private sequence extension](../operators/finite-leaf-extension.md)
agree on each of the [four covering conditions](lindelof-products-proper-surjections.md)
of being Alster, being productively Lindelöf, being powerfully Lindelöf,
and having a Lindelöf square.

## Proof

The original copy of $X$ is closed. Label the added points by
$D=X\times\mathbb N$ with $r(x,n)=x$. Each open neighbourhood of
an original point contains all points over a neighbourhood of that point
except possibly finitely many added points. Apply the
[finite exception criterion](lindelof-products-adding-leaves.md). $\blacksquare$
