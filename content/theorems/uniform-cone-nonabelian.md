---
name: "Noncommuting height changes"
kind: transfer
operator: uniform-cone
clauses:
  - [~result.abelian-homeomorphism-group]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.UniformCone.not_abelian
---
## Statement

Over a nonempty base, the [uniform-height cone](../operators/uniform-cone.md)
has a [nonabelian homeomorphism group](../properties/abelian-homeomorphism-group.md).

## Proof

Consider the [height changes](uniform-cone-uncountable-group.md)
$f_{1/2}$ and $f_1$ on a ray. At height $1/2$ the first acts
trivially, but after applying $f_1$ the first strictly lowers the
height. Thus the two orders of composition give different results. $\blacksquare$
