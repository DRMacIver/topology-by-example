---
name: 'Recognition of the closed disc'
status: lean
lean: TopologyByExample.homeomorph_closedBall_filledJuliaSet_iff
order: 12
---
## Statement

$K_c$ is homeomorphic to a closed disc if and only if $J_c$ is a Jordan curve.

## Proof

A disc is locally connected and has no cut point. Thus if $K_c$ is
a disc, [local connectedness passes to the boundary](local-connectedness.md)
and the [cut point test](cuts.md) makes $J_c$ a Jordan curve.
Conversely the [plane homeomorphism](simultaneous.md) restricts to the
required homeomorphism on the closed disc. $\blacksquare$
