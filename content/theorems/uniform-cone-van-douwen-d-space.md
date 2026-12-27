---
name: "Uniform-height cones and the D-space property"
kind: transfer
operator: uniform-cone
rule: iff-all
property: van-douwen-d-space
status: lean
lean: TopologyByExample.UniformCone.vanDouwenDSpace_iff
---
## Statement

The [uniform-height cone](../operators/uniform-cone.md) $C_u(X)$ is a
[D-space](../properties/van-douwen-d-space.md) if and only if $X$ is.

## Proof

*If $X$ is a D-space.* Take a neighbourhood assignment on the cone. The
neighbourhood assigned to the apex covers all points below some
$\delta>0$, with $\delta\le 1$. The remaining closed slab is a copy of
$X\times[\delta,1]$ and is a [D-space](product-compact-van-douwen-d-space.md).
Restrict the assignment to the slab and take a closed discrete kernel
there. Adding the apex preserves closed discreteness, since the slab
and the apex are disjoint closed sets. The enlarged kernel covers the
cone by its assigned neighbourhoods.

*If $C_u(X)$ is a D-space.* The copy of $X$ at height one is closed, so the forward implication
follows by [closed heredity](closed-subspace-van-douwen-d-space.md). $\blacksquare$
