---
name: Torsion-free homology in van Douwen D-spaces of dimension at most one under semilocal contractibility
kind: implication
hypotheses: [dim-at-most-one, semilocally-contractible, van-douwen-d-space, aspherical]
conclusion: torsion-free-homology
status: lean
lean: TopologyByExample.LiftedGroups.torsionFree
lean_proof: "@TopologyByExample.LiftedGroups.torsionFree X t h4 (@TopologyByExample.LiftedGroups.of_kernel X t h1 h3 (@TopologyByExample.LiftedGroups.contract X t h2))"
---
## Statement

Let $X$ be a [D-space in the sense of van Douwen](../properties/van-douwen-d-space.md)
of [dimension at most one](../properties/dim-at-most-one.md).
Suppose $X$ is [semilocally contractible](../properties/semilocally-contractible.md).
If $X$ is [aspherical](../properties/aspherical.md), then $X$ has
[torsion-free homology](../properties/torsion-free-homology.md).

## Proof

Point closures are [compact](finite-dimensional-compact-point-closures.md).
Every closed countably compact subset inherits the D-space property.
Given an open cover of that subset, assign a covering neighbourhood
to each point. The closed discrete kernel is finite by countable
compactness, giving a finite subcover.

Each point has an open neighbourhood whose inclusion into $X$ is
nullhomotopic. Thus any loop there contracts freely in $X$, so its
class is also trivial at its basepoint.
Hence two paths in this open neighbourhood with the same endpoints
are homotopic relative to their endpoints in $X$.

The fundamental groups therefore admit
[partial lifts through a free group](order-two-partial-lifts.md).
Asphericity then gives
[torsion-free integral homology](partial-lifts-torsion-free-homology.md). $\blacksquare$
