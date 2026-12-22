---
name: Vanishing of homology in a star of pointed copies
kind: general
concerns:
  operators: [point-star]
  properties: [acyclic, rationally-acyclic, trivial-first-homology]
status: lean
lean: TopologyByExample.PointStar.vanish
---
## Statement

Let $X$ be nonempty, $R$ a commutative ring and $n>0$. If $H_n(X;R)=0$,
then $H_n(S(X);R)=0$ for its [star of pointed copies](../operators/point-star.md).

## Proof

Each open spoke retracts onto its branch by
[sending the hub to the marked point](point-star-retract.md).
This is a deformation retraction. Leave the hub in place until the last
instant, when it moves to the marked point. Continuity follows since
every neighbourhood of the marked point contains the hub.

The homology in degree $n$ thus vanishes on each spoke. It vanishes on
finite unions of spokes by induction, since a new spoke meets a nonempty
union of other spokes [in one point](vanishing-on-two-open-sets-meeting-in-a-point.md).
Every class has [compact support](compact-support-singular-homology.md),
hence comes from such a finite union by compactness. It is therefore zero. $\blacksquare$
