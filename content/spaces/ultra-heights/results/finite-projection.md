---
name: Finite projections of compact sets
order: 2
status: lean
lean: TopologyByExample.UltraHeights.projection_finite
---
## Statement

Every compact subset of the [strip with selected heights removed](../index.md)
has finite projection onto the horizontal coordinate.

## Proof

For a compact set $K$, let $E_q$ be the projection of the part of $K$
at height at least $q$. This part is closed in $K$ by the lower-ray
topology, so $E_q$ is compact and hence closed in $H$.

If the projection $E_0$ of $K$ is infinite, consider the assigned point
$x_E\in E_0$. The fibre of $K$ there is nonempty and compact. Its heights
have a maximum $t$, since otherwise the rays cut out by heights in that
fibre would cover it without a finite subcover. Now $x_E\in E_q$ exactly
when $q\le t$. This says that the point $(x_E,t)$ was removed, a
contradiction. $\blacksquare$
