---
name: Every nonempty Gδ has full size
status: lean
lean: TopologyByExample.StarUltrafilters.mk_gdelta
order: 20
---
## Statement

Every nonempty $G_\delta$ subset of $X$ has cardinality
$2^{2^{2^{\aleph_1}}}$, the size of the whole space.

## Proof

Apply the [intersection bound](../../../theorems/good-ultrafilter-large-intersections.md)
with $\kappa=\aleph_1$ to a countable family of open sets defining the
$G_\delta$. Taking each open set to be $X$ gives the size of $X$. $\blacksquare$
