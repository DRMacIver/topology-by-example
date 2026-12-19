---
name: Vanishing Euler characteristic in a cocountable coarsening
kind: transfer
operator: cocountable-coarsening
clauses:
  - [~arg1.compact, ~arg1.metrizable, ~arg1.euler-characteristic-zero, result.euler-characteristic-zero]
  - [~arg1.compact, ~arg1.metrizable, ~result.euler-characteristic-zero, arg1.euler-characteristic-zero]
status: lean
lean: TopologyByExample.CocountableAt.euler_iff
lean_proof: "⟨fun hc hm h ↦ by let := hc; let := hm; exact (TopologyByExample.CocountableAt.euler_iff (p := Classical.choice)).mpr h, fun hc hm h ↦ by let := hc; let := hm; exact (TopologyByExample.CocountableAt.euler_iff (p := Classical.choice)).mp h⟩"
---
## Statement

Let $X$ be [compact](../properties/compact.md) and
[metrizable](../properties/metrizable.md). Its
[cocountable coarsening](../operators/cocountable-coarsening.md)
$\mathcal{C}(X)$ has [Euler characteristic zero](../properties/euler-characteristic-zero.md)
if and only if $X$ does.

## Proof

The [rational homology isomorphisms](cocountable-coarsening-homology.md)
give equal dimensions in each degree. If either space has finite-dimensional
total rational homology, so does the other, and the two alternating sums
of Betti numbers agree. $\blacksquare$
