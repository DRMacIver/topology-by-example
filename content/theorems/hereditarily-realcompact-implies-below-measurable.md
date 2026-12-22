---
name: Hereditarily realcompact spaces lie below every measurable cardinal
kind: implication
hypotheses: [hereditarily-realcompact]
conclusion: below-measurable
status: lean
lean: TopologyByExample.belowMeasurable_of_hereditarilyRealcompact
---
## Statement

Every [hereditarily realcompact](../properties/hereditarily-realcompact.md)
space has [cardinality below every measurable cardinal](../properties/below-measurable.md).

## Proof

A countably complete ultrafilter on a [realcompact](../properties/realcompact.md)
space converges. Indeed, embed the space as a closed subspace of a product of
real lines. For each coordinate, take a countable base of the line. For each
basic open set choose its inverse image or the complement of that inverse image,
whichever belongs to the ultrafilter. The intersection of these choices belongs
to the ultrafilter by countable completeness, and the coordinate is constant
there since the base separates points. Thus the ultrafilter converges in each
coordinate, hence in the product, and closedness puts the limit in the image.

Let $X$ be hereditarily realcompact and let $x$ be the limit of a countably
complete ultrafilter on $X$. If the ultrafilter omits $\{x\}$, it contains
$X \setminus \{x\}$. Its restriction to this subspace is still countably
complete, so it converges there, giving a second limit in $X$. This contradicts
the Hausdorff property of $X$. $\blacksquare$
