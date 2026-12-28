---
name: Uniform-height cones over nonempty spaces are not almost P-spaces
kind: transfer
operator: uniform-cone
clauses:
  - [~result.almost-p-space]
conditions:
  - arg1.nonempty
status: lean
lean: TopologyByExample.UniformCone.not_almostP
---
## Statement

The [uniform-height cone](../operators/uniform-cone.md) over a
nonempty space is not an [almost P-space](../properties/almost-p-space.md).

## Proof

The apex forms a nonempty $G_\delta$ set, since it is the inverse
image of $\{0\}$ under the continuous real height function.
It has empty interior, since every neighbourhood of the apex
contains points of sufficiently small positive height on any
fixed ray. $\blacksquare$
