---
name: Countable dispersion sets in uniform-height cones
kind: transfer
operator: uniform-cone
clauses:
  - [~arg1.metrizable, ~arg1.countable, result.has-countable-dispersion-set]
  - [~result.has-countable-dispersion-set, arg1.countable]
status: lean
lean: TopologyByExample.UniformCone.countable_of_dispersion
lean_proof: "⟨fun hm hc ↦ by let := hm; let := hc; exact TopologyByExample.UniformCone.dispersion_of_countable, TopologyByExample.UniformCone.countable_of_dispersion⟩"
---
## Statement

If the [uniform-height cone](../operators/uniform-cone.md) over $X$ has a [countable dispersion set](../properties/has-countable-dispersion-set.md), then $X$ is [countable](../properties/countable.md). The converse holds when $X$ is [metrizable](../properties/metrizable.md).

## Proof

A dispersion set must meet each of the pairwise disjoint connected sets $\{x\}\times(0,1]$.

Conversely, for countable metrizable $X$, remove the apex and all points at rational heights. This removes only countably many points. A connected subset of the remainder has constant height since its heights form an interval missing the rationals. Each positive level is a copy of $X$, which is totally disconnected since the distance from any fixed point takes only countably many values. $\blacksquare$
