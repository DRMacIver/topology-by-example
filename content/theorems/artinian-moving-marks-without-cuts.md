---
name: Removing marked cut points while retaining a motion
kind: general
concerns:
  properties: [artinian, t0, finite, connected, has-cut-point, has-isolated-point,
    has-closed-point, abelian-homeomorphism-group, torsion-homeomorphism-group,
    homeomorphism-fixed-point-property]
status: lean
lean: TopologyByExample.MarkedFibres.Moving.suppress
---
## Statement

Let $X$ be a connected [Artinian](../properties/artinian.md)
T₀ space with closed points. Mark a proper subset as in the
[moving marks construction](infinite-moving-marked-indiscrete-fibres.md),
with no closed point marked.

[Adjoin one predecessor to each isolated point](artinian-removing-isolated-cuts.md).
There is a marking of the extended space satisfying the same motion
hypotheses, with no closed point and no cut point marked. A marked
isolated point exists exactly when it did originally. The unmarked
set is finite exactly when it was originally finite.

The extra hypothesis allowing doubleton fibres is preserved, as is
the existence of a mark-preserving homeomorphism of infinite order.

## Proof

Give each new point the same marking as the isolated point by which it was
indexed. The new points are precisely the isolated points. None is
closed, and they leave all old closed points closed. The homeomorphisms
of the extension correspond to those of the original space, acting on
new points exactly as on their labels. In particular a homeomorphism
moving every marked point still does so, the subgroup preserving the
marks is unchanged up to isomorphism, and pointwise fixation of the
unmarked set passes to the extension. Only finitely many points were added.

Deleting any new point leaves the connected old space, to which every
remaining new point is joined by specialisation. A cut point must be
[open or closed](cut-point-space-open-or-closed.md), so all remaining cut
points are closed and unmarked. $\blacksquare$
