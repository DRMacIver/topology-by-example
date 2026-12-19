---
name: Finite fundamental groups in a cocountable coarsening
kind: transfer
operator: cocountable-coarsening
clauses:
  - [~arg1.compact, ~arg1.metrizable, ~arg1.finite-fundamental-group, result.finite-fundamental-group]
  - [~arg1.compact, ~arg1.metrizable, ~result.finite-fundamental-group, arg1.finite-fundamental-group]
status: lean
lean: TopologyByExample.CocountableAt.finite_iff
lean_proof: "⟨fun hc hm h ↦ by let := hc; let := hm; exact (TopologyByExample.CocountableAt.finite_iff (p := Classical.choice)).mpr h, fun hc hm h ↦ by let := hc; let := hm; exact (TopologyByExample.CocountableAt.finite_iff (p := Classical.choice)).mp h⟩"
---
## Statement

Let $X$ be [compact](../properties/compact.md) and
[metrizable](../properties/metrizable.md). Its
[cocountable coarsening](../operators/cocountable-coarsening.md)
$\mathcal{C}(X)$ has [finite fundamental groups](../properties/finite-fundamental-group.md)
if and only if $X$ does.

## Proof

At each basepoint the [isomorphism in degree one](cocountable-coarsening-homotopy-groups.md)
gives a bijection between the two fundamental groups, so they have the same cardinality. $\blacksquare$
