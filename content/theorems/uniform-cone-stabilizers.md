---
name: "Point stabilizers on a uniform-height cone"
kind: transfer
operator: uniform-cone
clauses:
  - [result.nontrivial-point-stabilizers]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.UniformCone.nontrivial_stabilizers
---
## Statement

Over a nonempty base, every point of the
[uniform-height cone](../operators/uniform-cone.md) has a
[nontrivial stabilizer](../properties/nontrivial-point-stabilizers.md).

## Proof

For a point of height $r>0$ use the
[height change](uniform-cone-uncountable-group.md) $f_r$. It fixes
the point and moves points at height $r/2$. For the apex take $f_1$. $\blacksquare$
