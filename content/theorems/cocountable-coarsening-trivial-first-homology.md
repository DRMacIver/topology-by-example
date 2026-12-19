---
name: First homology of a cocountable coarsening
kind: transfer
operator: cocountable-coarsening
clauses:
  - [~arg1.compact, ~arg1.metrizable, ~arg1.trivial-first-homology, result.trivial-first-homology]
  - [~arg1.compact, ~arg1.metrizable, ~result.trivial-first-homology, arg1.trivial-first-homology]
status: lean
lean: TopologyByExample.CocountableAt.trivialFirst_iff
lean_proof: "⟨fun hc hm h ↦ by let := hc; let := hm; exact (TopologyByExample.CocountableAt.trivialFirst_iff (p := Classical.choice)).mpr h, fun hc hm h ↦ by let := hc; let := hm; exact (TopologyByExample.CocountableAt.trivialFirst_iff (p := Classical.choice)).mp h⟩"
---
## Statement

Let $X$ be [compact](../properties/compact.md) and
[metrizable](../properties/metrizable.md). Its
[cocountable coarsening](../operators/cocountable-coarsening.md)
$\mathcal{C}(X)$ has [trivial first homology](../properties/trivial-first-homology.md)
if and only if $X$ does.

## Proof

The [singular homology isomorphism](cocountable-coarsening-homology.md)
with integral coefficients in degree one identifies the two groups.
If either group is trivial so is the other. $\blacksquare$
