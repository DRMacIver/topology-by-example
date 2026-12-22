---
name: Finitely generated homology in van Douwen D-spaces of dimension at most one under local path connectedness
kind: implication
hypotheses: [dim-at-most-one, locally-path-connected, semilocally-simply-connected, van-douwen-d-space, aspherical, path-connected, finitely-generated-fundamental-group]
conclusion: finitely-generated-homology
status: lean
lean: TopologyByExample.LiftedGroups.fg
lean_proof: "@TopologyByExample.LiftedGroups.fg X t h5 h6 h7 (@TopologyByExample.LiftedGroups.of_kernel X t h1 h4 (@TopologyByExample.LiftedGroups.path X t h2 h3))"
---
## Statement

Let $X$ be a [D-space in the sense of van Douwen](../properties/van-douwen-d-space.md)
of [dimension at most one](../properties/dim-at-most-one.md).
Suppose $X$ is [locally path connected](../properties/locally-path-connected.md)
and [semilocally simply connected](../properties/semilocally-simply-connected.md).
If $X$ is [aspherical](../properties/aspherical.md) and
[path connected](../properties/path-connected.md) with
[finitely generated fundamental group](../properties/finitely-generated-fundamental-group.md),
then $X$ has [finitely generated total homology](../properties/finitely-generated-homology.md).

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
Apply [finite generation of total homology](partial-lifts-total-homology.md)
for aspherical spaces with these lifts. $\blacksquare$
