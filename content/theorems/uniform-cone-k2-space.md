---
name: "Compact Hausdorff tests on uniform-height cones"
kind: transfer
operator: uniform-cone
rule: iff-all
property: k2-space
status: lean
lean: TopologyByExample.UniformCone.compactlyGenerated_iff
---
## Statement

The [uniform-height cone](../operators/uniform-cone.md) on $X$ is a
[$k_2$-space](../properties/k2-space.md) exactly when $X$ is.

## Proof

*From the base to the cone.* Suppose $X$ is a $k_2$-space and $U$
has open inverse images under all continuous maps from compact
Hausdorff spaces into the cone. The
[locally compact Hausdorff factor theorem](product-k2-space-locally-compact-t2.md)
gives openness on $X\times(0,1]$. If $U$ contains the apex and
misses a point of every uniform strip, a sequence outside $U$
with heights tending to zero converges to the apex. This defines
a continuous map from the one-point compactification of the
discrete naturals, with inverse image of $U$ the nonopen singleton
at infinity.

*From the cone to the base.* Apply [closed heredity](closed-subspaces-k2.md)
to the copy of $X$ at height one. $\blacksquare$
