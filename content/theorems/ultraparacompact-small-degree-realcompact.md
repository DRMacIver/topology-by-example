---
name: 'Realcompactness from disjoint open refinements and small Lindelöf degree'
kind: general
concerns: {properties: [ultraparacompact, tychonoff-space, realcompact]}
status: lean
lean: TopologyByExample.OrdinalTail.realcompact_of_disjoint
---
## Statement

Every [ultraparacompact](../properties/ultraparacompact.md)
Tychonoff space of Lindelöf degree at most $2^{\mathfrak c}$
is [realcompact](../properties/realcompact.md).

## Proof

Let $X$ be such a space. It suffices to show that every
ultrafilter on $X$ along which all continuous real functions
have finite limits converges in $X$. Indeed, a point in the
closure of the image of $X$ under evaluation in all those
functions is the limit of an ultrafilter from $X$. Convergence
in $X$ then puts the point in the image, and the Tychonoff
hypothesis makes evaluation an embedding.

Suppose such an ultrafilter has no limit. Cover $X$ by open
sets outside the ultrafilter, take a disjoint open refinement
and retain a subcover of size at most $2^{\mathfrak c}$.
The map assigning to each point its unique member of this
subcover is continuous into the discrete set of labels.

The label space lies [below every measurable cardinal](cardinality-at-most-2-to-c-implies-below-measurable.md)
and hence is [realcompact](paracompact-hausdorff-below-measurable-implies-realcompact.md).
The image ultrafilter therefore converges, since its continuous
real functions have finite limits, so one fibre lies in the
original ultrafilter. This contradicts containment of that
fibre in a member of the original cover. $\blacksquare$
