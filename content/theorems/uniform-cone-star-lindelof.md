---
name: 'Star-Lindelöfness of uniform-height cones'
kind: transfer
operator: uniform-cone
rule: iff-all
property: star-lindelof
status: lean
lean: TopologyByExample.StarCover.FamilyStar.cone_iff
---
## Statement

The [uniform-height cone](../operators/uniform-cone.md) over $X$ is
[star-Lindelöf](../properties/star-lindelof.md) if and only if $X$ is.

## Proof

*From the base to the cone.* The empty space gives a one-point cone.
For a nonempty base, [taking the product with $[0,1]$](product-star-lindelof-compact.md)
preserves the property. So does the [continuous surjection](family-star-continuous-images.md)
onto the cone that collapses the bottom of the cylinder to the apex.
Continuity at the bottom follows from the uniform height condition at
the apex.

*From the cone to the base.* The empty base satisfies the condition
vacuously. Otherwise project the part of positive height onto $X$,
sending the apex to an arbitrary point of $X$. The map is continuous
on the open part of positive height. The closed set at height one
maps onto $X$ and lies inside the interior of the closed set at
heights at least $1/2$. Apply the [closed set criterion for families](family-star-continuity-near-closed-sets.md). $\blacksquare$
