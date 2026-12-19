---
name: Point swaps in homogeneous Polish countable dense homogeneous spaces with open components
kind: implication
hypotheses: [completely-metrizable, separable, homogeneous, open-components, countable-dense-homogeneous]
conclusion: bihomogeneous
status: lean
lean: TopologyByExample.PolishSpaces.homogeneous_polish_cdh_bihomogeneous_of_openComponents
---
## Statement

A [homogeneous](../properties/homogeneous.md) [Polish](../properties/polish.md)
[countable dense homogeneous](../properties/countable-dense-homogeneous.md)
space with [open components](../properties/open-components.md) is
[bihomogeneous](../properties/bihomogeneous.md).

## Proof

Each component is closed, hence Polish. A singleton is countable dense
homogeneous, and the [component theorem](cdh-nontrivial-components.md)
gives the same conclusion for larger components. Thus each component
is [strongly 2-homogeneous](connected-polish-cdh-implies-strongly-2-homogeneous.md),
so it admits a homeomorphism interchanging any two of its points.

The [extension argument for open components](homogeneous-open-bihomogeneous-components.md)
now gives a swap for any two points of the whole space. $\blacksquare$
