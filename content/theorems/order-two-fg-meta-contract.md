---
name: Finitely generated homology in countably metacompact meta-Lindelöf spaces of dimension at most one under semilocal contractibility
kind: implication
hypotheses: [dim-at-most-one, semilocally-contractible, countably-metacompact, meta-lindelof, aspherical, path-connected, finitely-generated-fundamental-group]
conclusion: finitely-generated-homology
status: lean
lean: TopologyByExample.LiftedGroups.fg
lean_proof: "@TopologyByExample.LiftedGroups.fg X t h5 h6 h7 (@TopologyByExample.LiftedGroups.of_meta X t h1 h3 h4 (@TopologyByExample.LiftedGroups.contract X t h2))"
---
## Statement

Let $X$ be a [countably metacompact](../properties/countably-metacompact.md)
[meta-Lindelöf](../properties/meta-lindelof.md) space
of [dimension at most one](../properties/dim-at-most-one.md).
Suppose $X$ is [semilocally contractible](../properties/semilocally-contractible.md).
If $X$ is [aspherical](../properties/aspherical.md) and
[path connected](../properties/path-connected.md) with
[finitely generated fundamental group](../properties/finitely-generated-fundamental-group.md),
then $X$ has [finitely generated total homology](../properties/finitely-generated-homology.md).

## Proof

Point closures are countably compact by countable metacompactness.
Every closed countably compact subset inherits meta-Lindelöfness
and is [compact](countably-compact-meta-lindelof-implies-compact.md).
In particular the point closures are compact.

Each point has an open neighbourhood whose inclusion into $X$ is
nullhomotopic. Thus any loop there contracts freely in $X$, so its
class is also trivial at its basepoint.
Hence two paths in this open neighbourhood with the same endpoints
are homotopic relative to their endpoints in $X$.

The fundamental groups therefore admit
[partial lifts through a free group](order-two-partial-lifts.md).
Apply [finite generation of total homology](partial-lifts-total-homology.md)
for aspherical spaces with these lifts. $\blacksquare$
