---
name: Uniform-height cones preserve local connectedness
kind: transfer
operator: uniform-cone
rule: all-implies
property: locally-connected
lean: TopologyByExample.UniformCone.locallyConnectedSpace
status: lean
---
## Statement

If $X$ is locally connected, its uniform-height cone is locally connected.

## Proof

The positive-height part is the open product $X\times(0,1]$, which is locally connected. At the apex, the strips form a neighbourhood basis of connected sets: every point of a strip is joined to the apex along its radial segment. $\blacksquare$
