---
name: Torsion-free homology in van Douwen D-spaces of dimension at most one under local path connectedness
kind: implication
hypotheses: [dim-at-most-one, locally-path-connected, semilocally-simply-connected, van-douwen-d-space, aspherical]
conclusion: torsion-free-homology
status: lean
lean: TopologyByExample.LiftedGroups.torsionFree
lean_proof: "@TopologyByExample.LiftedGroups.torsionFree X t h5 (@TopologyByExample.LiftedGroups.of_kernel X t h1 h4 (@TopologyByExample.LiftedGroups.path X t h2 h3))"
---
## Statement

Let $X$ be a [D-space in the sense of van Douwen](../properties/van-douwen-d-space.md)
of [dimension at most one](../properties/dim-at-most-one.md).
Suppose $X$ is [locally path connected](../properties/locally-path-connected.md)
and [semilocally simply connected](../properties/semilocally-simply-connected.md).
If $X$ is [aspherical](../properties/aspherical.md), then $X$ has
[torsion-free homology](../properties/torsion-free-homology.md).

## Proof

Point closures are [compact](finite-dimensional-compact-point-closures.md).
Every closed countably compact subset inherits the D-space property.
Given an open cover of that subset, assign a covering neighbourhood
to each point. The closed discrete kernel is finite by countable
compactness, giving a finite subcover.

Take a path connected open neighbourhood in which all loops based
at the centre contract in $X$. Conjugating by paths to the centre
gives the same conclusion for loops based anywhere in the neighbourhood.
Hence two paths in this open neighbourhood with the same endpoints
are homotopic relative to their endpoints in $X$.

The fundamental groups therefore admit
[partial lifts through a free group](order-two-partial-lifts.md).
Asphericity then gives
[torsion-free integral homology](partial-lifts-torsion-free-homology.md). $\blacksquare$
