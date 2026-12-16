---
name: Discrete realcompact spaces lie below every measurable cardinal
kind: implication
hypotheses: [discrete, realcompact]
conclusion: below-measurable
status: lean
lean: TopologyByExample.belowMeasurable_of_discrete_of_realcompact
---
## Statement

A [discrete](../properties/discrete.md) [realcompact](../properties/realcompact.md) space
has [cardinality below every measurable cardinal](../properties/below-measurable.md).

## Proof

Let $F$ be a countably complete ultrafilter on the space. Embed the space as a
closed subspace of a product of real lines. For each coordinate, take a countable
base of the line and, for each basic open set, choose its preimage or the
complement of its preimage according to which lies in $F$. The intersection of
these countably many choices still belongs to $F$. The coordinate is constant
on this intersection since the base separates points.

The image ultrafilter therefore converges coordinatewise, hence in the product.
Closedness places the limit in the image. Thus $F$ converges in the discrete
space, so it contains a singleton. $\blacksquare$
