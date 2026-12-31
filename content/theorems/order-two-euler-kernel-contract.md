---
name: Abelian fundamental groups at Euler characteristic zero in van Douwen D-spaces of dimension at most one under semilocal contractibility
kind: implication
hypotheses: [dim-at-most-one, semilocally-contractible, van-douwen-d-space, path-connected, aspherical, euler-characteristic-zero, finitely-generated-fundamental-group]
conclusion: abelian-fundamental-group
status: lean
lean: TopologyByExample.LiftedGroups.abelian_of_aspherical_euler
lean_proof: "@TopologyByExample.LiftedGroups.abelian_of_aspherical_euler X t h4 h5 h6 h7 (@TopologyByExample.LiftedGroups.of_kernel X t h1 h3 (@TopologyByExample.LiftedGroups.contract X t h2))"
---
## Statement

Let $X$ be a [D-space in the sense of van Douwen](../properties/van-douwen-d-space.md)
of [dimension at most one](../properties/dim-at-most-one.md).
Suppose $X$ is [semilocally contractible](../properties/semilocally-contractible.md).
If $X$ is [path connected](../properties/path-connected.md)
and [aspherical](../properties/aspherical.md), with
[vanishing Euler characteristic](../properties/euler-characteristic-zero.md)
and [finitely generated fundamental groups](../properties/finitely-generated-fundamental-group.md),
then $X$ has [abelian fundamental groups](../properties/abelian-fundamental-group.md).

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
Fix $x\in X$. Finite generation now gives
[freeness of the fundamental group](partial-lifts-free-fundamental-groups.md)
at $x$. Asphericity and vanishing Euler characteristic give
[first Betti number one](partial-lifts-aspherical-euler-zero-betti-one.md),
so the group is [cyclic](free-fundamental-group-betti-one-cyclic.md)
and therefore abelian. $\blacksquare$
