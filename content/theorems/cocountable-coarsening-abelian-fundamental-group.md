---
name: Abelian fundamental groups in a cocountable coarsening
kind: transfer
operator: cocountable-coarsening
clauses:
  - [~arg1.compact, ~arg1.metrizable, ~arg1.abelian-fundamental-group, result.abelian-fundamental-group]
  - [~arg1.compact, ~arg1.metrizable, ~result.abelian-fundamental-group, arg1.abelian-fundamental-group]
status: lean
lean: TopologyByExample.CocountableAt.abelian_iff
lean_proof: "⟨fun hc hm h ↦ by let := hc; let := hm; exact (TopologyByExample.CocountableAt.abelian_iff (p := Classical.choice)).mpr h, fun hc hm h ↦ by let := hc; let := hm; exact (TopologyByExample.CocountableAt.abelian_iff (p := Classical.choice)).mp h⟩"
---
## Statement

Let $X$ be [compact](../properties/compact.md) and
[metrizable](../properties/metrizable.md). Its
[cocountable coarsening](../operators/cocountable-coarsening.md)
$\mathcal{C}(X)$ has [abelian fundamental groups](../properties/abelian-fundamental-group.md)
if and only if $X$ does.

## Proof

The [isomorphism in degree one](cocountable-coarsening-homotopy-groups.md)
at each basepoint and its inverse both take commuting pairs to commuting pairs. $\blacksquare$
