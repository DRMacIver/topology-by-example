---
name: Small subcontinua in the weighted subset cone can meet different rays
kind: general
concerns:
  properties: [compact, connected, metrizable]
status: lean
lean: TopologyByExample.WeightedSubsetCone.exists_subcontinuum_other_support
---
## Statement

In a [weighted subset cone](weighted-subset-cone.md) call the points
of a single support below the apex, together with the apex, a *ray*.
Let the base $C$ be a nondegenerate compact connected metric space and
let $m\le0$. Every neighbourhood of $\sigma(0)$ in $X_m$ contains
a compact connected set through $\sigma(0)$ lying below the apex
and meeting a ray other than the spine.

## Proof

Insert $c\in C$ at $\sigma(0)$ in $X_0$, viewing the result as a point
of $X_m$ by the inclusion in the common coordinates. By
[continuity of insertion](weighted-subset-cone-insertion.md), the
result lies in the given neighbourhood and below the apex for $c$ in
a neighbourhood of $p$. Choose a
[nondegenerate subcontinuum](local-subcontinuum.md) of this latter
neighbourhood through $p$. Its image under insertion is compact and
connected, contains $\sigma(0)$ and also contains a point with
support $\{p,c\}$ for some $c\ne p$. $\blacksquare$
