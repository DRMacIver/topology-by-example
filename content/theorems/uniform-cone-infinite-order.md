---
name: "An infinite-order homeomorphism of a uniform-height cone"
kind: transfer
operator: uniform-cone
clauses:
  - [~result.torsion-homeomorphism-group]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.UniformCone.not_torsion
---
## Statement

Over a nonempty base, the [uniform-height cone](../operators/uniform-cone.md)
has a homeomorphism of [infinite order](../properties/torsion-homeomorphism-group.md).

## Proof

The [height change](uniform-cone-uncountable-group.md) $f_1$ strictly
decreases every height in $(0,1)$. Starting at height $1/2$, no
positive iterate returns to the original point. $\blacksquare$
