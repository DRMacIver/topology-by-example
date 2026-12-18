---
name: Integral acyclicity of a cocountable coarsening
kind: transfer
operator: cocountable-coarsening
clauses:
  - [~arg1.compact, ~arg1.metrizable, ~arg1.acyclic, result.acyclic]
  - [~arg1.compact, ~arg1.metrizable, ~result.acyclic, arg1.acyclic]
status: lean
lean: TopologyByExample.CocountableAt.acyclic_iff
lean_proof: "⟨fun hc hm h ↦ by let := hc; let := hm; exact (TopologyByExample.CocountableAt.acyclic_iff (p := Classical.choice)).mpr h, fun hc hm h ↦ by let := hc; let := hm; exact (TopologyByExample.CocountableAt.acyclic_iff (p := Classical.choice)).mp h⟩"
---
## Statement

Let $X$ be [compact](../properties/compact.md) and
[metrizable](../properties/metrizable.md). Its
[cocountable coarsening](../operators/cocountable-coarsening.md)
$\mathcal{C}(X)$ is [acyclic](../properties/acyclic.md) if and only if $X$ is.

## Proof

The spaces have the same points and are
[path connected simultaneously](cocountable-coarsening-path-connected.md).
In every positive degree the two integral homology groups are
[isomorphic](cocountable-coarsening-homology.md), so either both
vanish or neither does. $\blacksquare$
