---
name: Finite fundamental groups in van Douwen D-spaces of dimension at most one under semilocal contractibility
kind: implication
hypotheses: [dim-at-most-one, semilocally-contractible, van-douwen-d-space, finitely-generated-fundamental-group, trivial-first-homology]
conclusion: finite-fundamental-group
status: lean
lean: TopologyByExample.LiftedGroups.finite
lean_proof: "@TopologyByExample.LiftedGroups.finite X t h4 h5 (@TopologyByExample.LiftedGroups.of_kernel X t h1 h3 (@TopologyByExample.LiftedGroups.contract X t h2))"
---
## Statement

Let $X$ be a [D-space in the sense of van Douwen](../properties/van-douwen-d-space.md)
of [dimension at most one](../properties/dim-at-most-one.md).
Suppose $X$ is [semilocally contractible](../properties/semilocally-contractible.md).
If $X$ has [finitely generated fundamental groups](../properties/finitely-generated-fundamental-group.md)
and [trivial first homology](../properties/trivial-first-homology.md),
then $X$ has [finite fundamental groups](../properties/finite-fundamental-group.md).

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
Finite generation and vanishing first homology then make the
groups [trivial](partial-lifts-perfect-fundamental-group.md), hence finite. $\blacksquare$
