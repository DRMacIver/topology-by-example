---
name: Local compactness from homogeneity and strong local homogeneity outside R₀
kind: implication
hypotheses: [homogeneous, strongly-locally-homogeneous, ~r0]
conclusion: locally-compact
status: lean
lean: TopologyByExample.StrongLocalCones.locallyCompact
---
## Statement

Every [homogeneous](../properties/homogeneous.md)
[strongly locally homogeneous](../properties/strongly-locally-homogeneous.md)
space that fails [$R_0$](../properties/r0.md) is
[locally compact](../properties/locally-compact.md).

## Proof

In any neighbourhood of $x$ there is a
[principal upper set](homogeneous-slh-compact-contractible-cones.md)
that is itself a neighbourhood of $x$. It is compact because any open
cover has a member containing its least point, and that member covers
the entire upper set. $\blacksquare$
