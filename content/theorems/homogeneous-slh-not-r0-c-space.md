---
name: Homogeneous strongly locally homogeneous spaces failing R₀ are C-spaces
kind: implication
hypotheses: [homogeneous, strongly-locally-homogeneous, ~r0]
conclusion: c-space
status: lean
lean: TopologyByExample.StrongLocalCones.cSpace
---
## Statement

Every [homogeneous](../properties/homogeneous.md)
[strongly locally homogeneous](../properties/strongly-locally-homogeneous.md)
space that fails [$R_0$](../properties/r0.md) is a [$C$-space](../properties/c-space.md).

## Proof

The [principal upper sets form a neighbourhood basis](homogeneous-slh-compact-contractible-cones.md).
In particular, whenever $x\in U$ and $U$ is open, there is a $y\in U$
with $x$ in the interior of $\uparrow y$, as required. $\blacksquare$
