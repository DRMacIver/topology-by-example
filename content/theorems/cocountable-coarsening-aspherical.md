---
name: Asphericity of a cocountable coarsening
kind: transfer
operator: cocountable-coarsening
clauses:
  - [~arg1.compact, ~arg1.metrizable, ~arg1.aspherical, result.aspherical]
  - [~arg1.compact, ~arg1.metrizable, ~result.aspherical, arg1.aspherical]
status: lean
lean: TopologyByExample.CocountableAt.aspherical_iff
lean_proof: "⟨fun hc hm h ↦ by let := hc; let := hm; exact (TopologyByExample.CocountableAt.aspherical_iff (p := Classical.choice)).mpr h, fun hc hm h ↦ by let := hc; let := hm; exact (TopologyByExample.CocountableAt.aspherical_iff (p := Classical.choice)).mp h⟩"
---
## Statement

Let $X$ be [compact](../properties/compact.md) and
[metrizable](../properties/metrizable.md). Its
[cocountable coarsening](../operators/cocountable-coarsening.md)
$\mathcal{C}(X)$ is [aspherical](../properties/aspherical.md) if and only if $X$ is.

## Proof

For every basepoint and every $n\ge 2$, the
[isomorphism of homotopy groups](cocountable-coarsening-homotopy-groups.md)
identifies the two groups. Its surjectivity gives triviality in the
coarsening when the original group is trivial, and its injectivity
gives the converse. $\blacksquare$
