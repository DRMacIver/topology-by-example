---
name: Thin level cones are meagre in themselves
kind: transfer
operator: thin-level-cone
clauses:
  - [~result.second-category]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.ThinLevels.isMeagre_cone
lean_proof: "fun h ↦ h (TopologyByExample.ThinLevels.isMeagre_cone (X := X))"
---
## Statement

The [thin level cone](../operators/thin-level-cone.md) over a nonempty space is not of the [second category](../properties/second-category.md).

## Proof

The set $S$ is countable, and for each $y\in S$ the set $X\times\{y\}$ is closed in $\Lambda(X)$. It has no interior point, because $S$ has no isolated point. The apex is closed and not isolated. So the cone is the union of countably many nowhere dense sets. $\blacksquare$
