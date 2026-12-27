---
name: A compact image giving contractibility of a Toronto space
kind: general
concerns: {properties: [toronto, t1, path-connected, compact, second-countable, contractible]}
status: lean
lean: TopologyByExample.TorontoSpace.contractible_of_compact_image
---
## Statement

Let $X$ be an infinite [path connected](../properties/path-connected.md)
[T₁](../properties/t1.md) [Toronto space](../properties/toronto.md).
If some continuous map from a [compact](../properties/compact.md)
[second countable](../properties/second-countable.md) space into $X$
has image of cardinality $|X|$, then $X$ is
[contractible](../properties/contractible.md).

## Proof

Write $\kappa=|X|$. There are no isolated points, since a singleton
would then be clopen and disconnect $X$. Hence
[proper closed sets have size less than $\kappa$](toronto-small-closed.md).
Every nonempty open set has cardinality $\kappa$, so it is homeomorphic
to $X$ and to the given image. Consequently each such open set is a
continuous image of the same compact second countable space.

The sets whose complements have size less than $\kappa$ form a proper
filter, since a finite union of sets smaller than an infinite cardinal
is still smaller. Extend this filter to an ultrafilter. Every member of
the ultrafilter has cardinality $\kappa$, since otherwise its complement
would also belong to the ultrafilter. All these members are therefore
homeomorphic to $X$ and path connected.

The ultrafilter contains every nonempty open set. The
[compact image criterion](common-limit-compact-images.md) supplies a
curve converging to every point. This
[contracts the identity map](common-limit-map-contraction.md). $\blacksquare$
