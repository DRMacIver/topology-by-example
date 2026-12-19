---
name: Finite generation of fundamental groups in a cocountable coarsening
kind: transfer
operator: cocountable-coarsening
clauses:
  - [~arg1.compact, ~arg1.metrizable, ~arg1.finitely-generated-fundamental-group, result.finitely-generated-fundamental-group]
  - [~arg1.compact, ~arg1.metrizable, ~result.finitely-generated-fundamental-group, arg1.finitely-generated-fundamental-group]
status: lean
lean: TopologyByExample.CocountableAt.fgFundamental_iff
lean_proof: "⟨fun hc hm h ↦ by let := hc; let := hm; exact (TopologyByExample.CocountableAt.fgFundamental_iff (p := Classical.choice)).mpr h, fun hc hm h ↦ by let := hc; let := hm; exact (TopologyByExample.CocountableAt.fgFundamental_iff (p := Classical.choice)).mp h⟩"
---
## Statement

Let $X$ be [compact](../properties/compact.md) and
[metrizable](../properties/metrizable.md). Its
[cocountable coarsening](../operators/cocountable-coarsening.md)
$\mathcal{C}(X)$ has [finitely generated fundamental groups](../properties/finitely-generated-fundamental-group.md)
if and only if $X$ does.

## Proof

A finite generating set maps to a finite generating set under the
[isomorphism in degree one](cocountable-coarsening-homotopy-groups.md)
at each basepoint and under its inverse. $\blacksquare$
