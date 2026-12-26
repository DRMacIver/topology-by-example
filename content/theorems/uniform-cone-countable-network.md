---
name: "Countable networks and uniform cones"
kind: transfer
operator: uniform-cone
rule: iff-all
property: countable-network
status: lean
lean: TopologyByExample.UniformCone.countableNetwork_iff
---
## Statement

The [uniform-height cone](../operators/uniform-cone.md) over $X$
has a [countable network](../properties/countable-network.md)
if and only if $X$ does.

## Proof

*From the base to the cone.* Multiply each member of a countable
network on $X$ by each member of a countable base for $(0,1]$.
These products give a countable network on the positive cylinder.
Adjoin the singleton consisting of the apex.

*From the cone to the base.* Restrict a network on the cone to the
copy of $X$ at height one. $\blacksquare$
