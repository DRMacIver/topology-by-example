---
name: Torsion in the integral homology of a cocountable coarsening
kind: transfer
operator: cocountable-coarsening
clauses:
  - [~arg1.compact, ~arg1.metrizable, ~arg1.torsion-free-homology, result.torsion-free-homology]
  - [~arg1.compact, ~arg1.metrizable, ~result.torsion-free-homology, arg1.torsion-free-homology]
status: lean
lean: TopologyByExample.CocountableAt.torsionFree_iff
lean_proof: "⟨fun hc hm h ↦ by let := hc; let := hm; exact (TopologyByExample.CocountableAt.torsionFree_iff (p := Classical.choice)).mpr h, fun hc hm h ↦ by let := hc; let := hm; exact (TopologyByExample.CocountableAt.torsionFree_iff (p := Classical.choice)).mp h⟩"
---
## Statement

Let $X$ be [compact](../properties/compact.md) and
[metrizable](../properties/metrizable.md). Its
[cocountable coarsening](../operators/cocountable-coarsening.md)
$\mathcal{C}(X)$ has [torsion-free integral homology](../properties/torsion-free-homology.md)
if and only if $X$ does.

## Proof

For each $n$ and positive integer $k$, the
[integral homology isomorphism](cocountable-coarsening-homology.md)
in degree $n$ restricts to a bijection on the subgroups killed by $k$.
Thus each such subgroup is trivial in one space if and only if
it is trivial in the other. $\blacksquare$
