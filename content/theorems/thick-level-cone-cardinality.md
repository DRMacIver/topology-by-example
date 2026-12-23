---
name: The cardinality of thick level cones
kind: transfer
operator: thick-level-cone
clauses:
  - [~arg1.cardinality-at-most-c, result.cardinality-c]
  - [~result.cardinality-c, arg1.cardinality-at-most-c]
  - [~result.cardinality-less-than-c]
  - [~arg1.cardinality-at-most-2-to-c, result.cardinality-at-most-2-to-c]
  - [~result.cardinality-at-most-2-to-c, arg1.cardinality-at-most-2-to-c]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.ThickLevels.mk_cone
lean_proof: "⟨TopologyByExample.ThickLevels.mk_cone_eq_continuum_iff.2, TopologyByExample.ThickLevels.mk_cone_eq_continuum_iff.1, TopologyByExample.ThickLevels.not_mk_cone_lt_continuum, TopologyByExample.ThickLevels.mk_cone_le_iff.2, TopologyByExample.ThickLevels.mk_cone_le_iff.1⟩"
---
## Statement

Let $X$ be a nonempty space. The [thick level cone](../operators/thick-level-cone.md) over $X$ has [cardinality $\mathfrak c$](../properties/cardinality-c.md) if and only if $X$ has [cardinality at most $\mathfrak c$](../properties/cardinality-at-most-c.md). It never has [cardinality less than $\mathfrak c$](../properties/cardinality-less-than-c.md), and it has [cardinality at most $2^{\mathfrak c}$](../properties/cardinality-at-most-2-to-c.md) if and only if $X$ has.

## Proof

The set $S^+$ has cardinality $\mathfrak c$. So $|\Lambda^+(X)|=|X|\cdot\mathfrak c+1=\max(|X|,\mathfrak c)$. $\blacksquare$
