---
name: The cardinality of thin level cones
kind: transfer
operator: thin-level-cone
clauses:
  - [~arg1.countable, result.countable]
  - [~result.countable, arg1.countable]
  - [~arg1.cardinality-c, result.cardinality-c]
  - [~result.cardinality-c, arg1.cardinality-c]
  - [~arg1.cardinality-less-than-c, result.cardinality-less-than-c]
  - [~result.cardinality-less-than-c, arg1.cardinality-less-than-c]
  - [~arg1.cardinality-at-most-2-to-c, result.cardinality-at-most-2-to-c]
  - [~result.cardinality-at-most-2-to-c, arg1.cardinality-at-most-2-to-c]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.ThinLevels.mk_cone
lean_proof: "⟨TopologyByExample.ThinLevels.countable_cone_iff.2, TopologyByExample.ThinLevels.countable_cone_iff.1, TopologyByExample.ThinLevels.mk_cone_eq_continuum_iff.2, TopologyByExample.ThinLevels.mk_cone_eq_continuum_iff.1, TopologyByExample.ThinLevels.mk_cone_lt_continuum_iff.2, TopologyByExample.ThinLevels.mk_cone_lt_continuum_iff.1, TopologyByExample.ThinLevels.mk_cone_le_iff.2, TopologyByExample.ThinLevels.mk_cone_le_iff.1⟩"
---
## Statement

Let $X$ be a nonempty space. The [thin level cone](../operators/thin-level-cone.md) over $X$ is [countable](../properties/countable.md), has [cardinality $\mathfrak c$](../properties/cardinality-c.md), has [cardinality less than $\mathfrak c$](../properties/cardinality-less-than-c.md) or has [cardinality at most $2^{\mathfrak c}$](../properties/cardinality-at-most-2-to-c.md) if and only if $X$ has the same property.

## Proof

The set $S$ is countably infinite. So $|\Lambda(X)|=|X|\cdot\aleph_0+1=\max(|X|,\aleph_0)$. $\blacksquare$
