---
name: Path connectedness of a cocountable coarsening
kind: transfer
operator: cocountable-coarsening
clauses:
  - [~arg1.path-connected, result.path-connected]
  - [~arg1.compact, ~arg1.metrizable, ~result.path-connected, arg1.path-connected]
status: lean
lean: TopologyByExample.CocountableAt.pathConnected_iff
lean_proof: "⟨fun h ↦ by let := h; exact TopologyByExample.CocountableAt.pathConnected (p := Classical.choice), fun hc hm h ↦ by let := hc; let := hm; exact (TopologyByExample.CocountableAt.pathConnected_iff (p := Classical.choice)).mp h⟩"
---
## Statement

The [cocountable coarsening](../operators/cocountable-coarsening.md)
$\mathcal{C}(X)$ of a [path connected](../properties/path-connected.md)
space $X$ is path connected. The converse holds if $X$ is
[compact](../properties/compact.md) and [metrizable](../properties/metrizable.md).

## Proof

*Paths in $X$.* The identity $X\to\mathcal{C}(X)$ takes each path to a path.

*Paths in $\mathcal{C}(X)$.* For compact metrizable $X$, every path in
the coarsening [is a path in $X$](cocountable-coarsening-maps.md)
because the unit interval is sequential. Thus paths joining each pair
of points in the coarsening do the same in $X$. $\blacksquare$
