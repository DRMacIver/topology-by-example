---
name: Torsion in fundamental groups of a cocountable coarsening
kind: transfer
operator: cocountable-coarsening
clauses:
  - [~arg1.compact, ~arg1.metrizable, ~arg1.torsion-free-fundamental-group, result.torsion-free-fundamental-group]
  - [~arg1.compact, ~arg1.metrizable, ~result.torsion-free-fundamental-group, arg1.torsion-free-fundamental-group]
status: lean
lean: TopologyByExample.CocountableAt.torsionFreeFundamental_iff
lean_proof: "⟨fun hc hm h ↦ by let := hc; let := hm; exact (TopologyByExample.CocountableAt.torsionFreeFundamental_iff (p := Classical.choice)).mpr h, fun hc hm h ↦ by let := hc; let := hm; exact (TopologyByExample.CocountableAt.torsionFreeFundamental_iff (p := Classical.choice)).mp h⟩"
---
## Statement

Let $X$ be [compact](../properties/compact.md) and
[metrizable](../properties/metrizable.md). Its
[cocountable coarsening](../operators/cocountable-coarsening.md)
$\mathcal{C}(X)$ has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md)
if and only if $X$ does.

## Proof

The [isomorphism in degree one](cocountable-coarsening-homotopy-groups.md)
at each basepoint preserves the order of each element. Thus either group has
a nonidentity element of finite order exactly when the other does. $\blacksquare$
