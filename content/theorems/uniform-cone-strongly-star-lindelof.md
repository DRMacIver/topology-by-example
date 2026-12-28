---
name: 'Strong star-Lindelöfness of uniform-height cones'
kind: transfer
operator: uniform-cone
rule: iff-all
property: strongly-star-lindelof
status: lean
lean: TopologyByExample.StarCover.StronglyStarLindelof.cone_iff
---
## Statement

The [uniform-height cone](../operators/uniform-cone.md) over $X$ is
[strongly star-Lindelöf](../properties/strongly-star-lindelof.md) if and only if $X$ is.

## Proof

*From the base to the cone.* The empty space gives a one-point cone.
For a nonempty base, [taking the product with $[0,1]$](product-strongly-star-lindelof-compact-separable.md)
preserves the property. So does the [continuous surjection](point-star-continuous-images.md)
onto the cone that collapses the bottom of the cylinder to the apex.
Continuity at the bottom follows from the uniform height condition at
the apex.

*From the cone to the base.* The empty base satisfies the condition
vacuously. Otherwise project the part of positive height onto $X$,
sending the apex to an arbitrary point of $X$. This is continuous
on the open part of positive height and maps the closed set at
height one onto $X$. Apply the [closed set criterion for points](point-star-continuity-near-closed-sets.md). $\blacksquare$
