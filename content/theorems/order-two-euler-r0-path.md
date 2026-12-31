---
name: Abelian fundamental groups at Euler characteristic zero in R₀ spaces of dimension at most one under local path connectedness
kind: implication
hypotheses: [dim-at-most-one, locally-path-connected, semilocally-simply-connected, r0, path-connected, aspherical, euler-characteristic-zero, finitely-generated-fundamental-group]
conclusion: abelian-fundamental-group
status: lean
lean: TopologyByExample.LiftedGroups.abelian_of_aspherical_euler
lean_proof: "@TopologyByExample.LiftedGroups.abelian_of_aspherical_euler X t h5 h6 h7 h8 (@TopologyByExample.LiftedGroups.of_r0 X t h1 h4 (@TopologyByExample.LiftedGroups.path X t h2 h3))"
---
## Statement

Let $X$ be an [$R_0$](../properties/r0.md) space
of [dimension at most one](../properties/dim-at-most-one.md).
Suppose $X$ is [locally path connected](../properties/locally-path-connected.md)
and [semilocally simply connected](../properties/semilocally-simply-connected.md).
If $X$ is [path connected](../properties/path-connected.md)
and [aspherical](../properties/aspherical.md), with
[vanishing Euler characteristic](../properties/euler-characteristic-zero.md)
and [finitely generated fundamental groups](../properties/finitely-generated-fundamental-group.md),
then $X$ has [abelian fundamental groups](../properties/abelian-fundamental-group.md).

## Proof

Take a path connected open neighbourhood in which all loops based
at the centre contract in $X$. Conjugating by paths to the centre
gives the same conclusion for loops based anywhere in the neighbourhood.
Hence two paths in this open neighbourhood with the same endpoints
are homotopic relative to their endpoints in $X$.

The fundamental groups therefore admit
[partial lifts through a free group](order-two-partial-lifts-r0.md).
Fix $x\in X$. Finite generation now gives
[freeness of the fundamental group](partial-lifts-free-fundamental-groups.md)
at $x$. Asphericity and vanishing Euler characteristic give
[first Betti number one](partial-lifts-aspherical-euler-zero-betti-one.md),
so the group is [cyclic](free-fundamental-group-betti-one-cyclic.md)
and therefore abelian. $\blacksquare$
