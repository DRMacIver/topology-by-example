---
name: Replacing a star selection by points in collectionwise normal spaces
kind: general
concerns: {properties: [collectionwise-normal, star-compact, strongly-star-compact, star-lindelof, strongly-star-lindelof]}
status: lean
lean: TopologyByExample.StarCover.FamilyStar.pointStar
---
## Statement

In a [collectionwise normal](../properties/collectionwise-normal.md)
space, [star-compactness](../properties/star-compact.md) implies
[strong star-compactness](../properties/strongly-star-compact.md),
and [star-Lindelöfness](../properties/star-lindelof.md) implies
[strong star-Lindelöfness](../properties/strongly-star-lindelof.md).

## Proof

For the given open cover choose a
[set $D$ with full star](separated-star-selection.md) meeting each
member at most once. The [singleton closures indexed by $D$](discrete-closures-of-separated-set.md)
form a discrete family. Expand these to a
[discrete open family](collectionwise-normal-discrete-open-expansions.md)
$(V_d)_{d\in D}$ with $\overline{\{d\}}\subseteq V_d$.

This is a locally finite family of open sets, each containing a
point closure. Hence [the bound on such families](star-selections-open-point-closures.md)
makes $D$ finite in the star-compact case and countable in the
star-Lindelöf case. $\blacksquare$
