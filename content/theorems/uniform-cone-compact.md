---
name: Uniform-height cones over nonempty compact spaces are compact
kind: transfer
operator: uniform-cone
rule: all-implies
property: compact
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.UniformCone.compactSpace
---
## Statement

The uniform-height cone over a nonempty compact space is compact.

## Proof

The cylinder collapse sends $(x,0)$ to the apex and sends $(x,t)$, for $t>0$,
to the point with coordinates $(x,t)$. It is a continuous surjection from
$X\times[0,1]$ onto the cone. Its domain is compact, so its image is compact.
$\blacksquare$
