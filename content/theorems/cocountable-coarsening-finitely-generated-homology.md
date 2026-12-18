---
name: Finite generation of total homology in a cocountable coarsening
kind: transfer
operator: cocountable-coarsening
clauses:
  - [~arg1.compact, ~arg1.metrizable, ~arg1.finitely-generated-homology, result.finitely-generated-homology]
  - [~arg1.compact, ~arg1.metrizable, ~result.finitely-generated-homology, arg1.finitely-generated-homology]
status: lean
lean: TopologyByExample.CocountableAt.fg_iff
lean_proof: "⟨fun hc hm h ↦ by let := hc; let := hm; exact (TopologyByExample.CocountableAt.fg_iff (p := Classical.choice)).mpr h, fun hc hm h ↦ by let := hc; let := hm; exact (TopologyByExample.CocountableAt.fg_iff (p := Classical.choice)).mp h⟩"
---
## Statement

Let $X$ be [compact](../properties/compact.md) and
[metrizable](../properties/metrizable.md). Its
[cocountable coarsening](../operators/cocountable-coarsening.md)
$\mathcal{C}(X)$ has [finitely generated total homology](../properties/finitely-generated-homology.md)
if and only if $X$ does.

## Proof

In each degree the [integral homology isomorphism](cocountable-coarsening-homology.md)
and its inverse carry finite generating sets to finite generating sets.
The groups also vanish in exactly the same degrees, so a bound on the
degrees of nonzero homology works in both spaces. $\blacksquare$
