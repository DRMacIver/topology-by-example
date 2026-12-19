---
name: Rational acyclicity of a cocountable coarsening
kind: transfer
operator: cocountable-coarsening
clauses:
  - [~arg1.compact, ~arg1.metrizable, ~arg1.rationally-acyclic, result.rationally-acyclic]
  - [~arg1.compact, ~arg1.metrizable, ~result.rationally-acyclic, arg1.rationally-acyclic]
status: lean
lean: TopologyByExample.CocountableAt.rational_iff
lean_proof: "⟨fun hc hm h ↦ by let := hc; let := hm; exact (TopologyByExample.CocountableAt.rational_iff (p := Classical.choice)).mpr h, fun hc hm h ↦ by let := hc; let := hm; exact (TopologyByExample.CocountableAt.rational_iff (p := Classical.choice)).mp h⟩"
---
## Statement

Let $X$ be [compact](../properties/compact.md) and
[metrizable](../properties/metrizable.md). Its
[cocountable coarsening](../operators/cocountable-coarsening.md)
$\mathcal{C}(X)$ is [rationally acyclic](../properties/rationally-acyclic.md) if and only if $X$ is.

## Proof

The spaces have the same points and are
[path connected simultaneously](cocountable-coarsening-path-connected.md).
The [homology isomorphisms](cocountable-coarsening-homology.md)
over $\mathbb{Q}$ identify their rational homology in every positive
degree, so vanishing in one space gives vanishing in the other. $\blacksquare$
