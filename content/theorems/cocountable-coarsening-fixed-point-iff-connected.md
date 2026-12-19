---
name: Connected cocountable coarsenings have the fixed-point property
kind: transfer
operator: cocountable-coarsening
clauses:
  - [~arg1.compact, ~arg1.metrizable, ~result.connected, result.fixed-point-property]
  - [~arg1.compact, ~arg1.metrizable, ~result.fixed-point-property, result.connected]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.CocountableAt.connected_iff_fixedPoint
lean_proof: "⟨fun hc hm h ↦ by let := hc; let := hm; exact (TopologyByExample.CocountableAt.connected_iff_fixedPoint (p := Classical.choice)).mp h, fun hc hm h ↦ by let := hc; let := hm; exact (TopologyByExample.CocountableAt.connected_iff_fixedPoint (p := Classical.choice)).mpr h⟩"
---
## Statement

Let $X$ be nonempty, [compact](../properties/compact.md) and
[metrizable](../properties/metrizable.md).
Its [cocountable coarsening](../operators/cocountable-coarsening.md)
$\mathcal{C}_p(X)$ is [connected](../properties/connected.md) if and only if
it has the [fixed-point property](../properties/fixed-point-property.md).

## Proof

*Connectedness gives a fixed point.* Since $X$ is nonempty it has a
chosen point $p$. By [the connectedness criterion](cocountable-coarsening-connected-isolated.md)
no point distinct from $p$ was isolated in $X$. Every continuous
self-map of the coarsening moving $p$ is therefore
[constant](cocountable-coarsening-constant-or-fixed.md), so fixes its value.

*The fixed-point property gives connectedness.* This holds
[for every space](fixed-point-property-implies-connected.md). $\blacksquare$
