---
name: 'The labelled example when $\mathfrak b=\mathfrak c$'
kind: general
concerns:
  properties: [countably-infinite, t2, almost-discrete, frechet-urysohn, strongly-frechet-urysohn, alpha-4, alpha-3, full-transversal-dichotomy, partial-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.Transversal.Sliced.exists_space
---
## Statement

Assume the [bounding number](bounding-dominating-splitting-numbers.md)
$\mathfrak b$ equals the continuum $\mathfrak c$.

There is a [countably infinite](../properties/countably-infinite.md)
[Hausdorff](../properties/t2.md)
[almost discrete](../properties/almost-discrete.md)
[strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md)
space with [$\alpha_4$](../properties/alpha-4.md) and
[cofinite capture on every row](transversal-all-rows.md)
at every point, failing [$\alpha_3$](../properties/alpha-3.md).
It satisfies the [unrestricted](transversal-overlap.md) and ordinary
[full transversal dichotomy](../properties/full-transversal-dichotomy.md)
and fails the [partial transversal dichotomy](../properties/partial-transversal-dichotomy.md).

## Proof

Use the [maximal almost-disjoint family on the grid](transversal-sparse-mad.md).
This family is infinite since it contains all the standard rows.
A bijection of the grid with $\mathbb N$ preserves finite
intersections, maximality and the thinning property. Apply the
[labelling construction](transversal-sliced-model.md). $\blacksquare$

The [construction by splitting codes](transversal-fourth-zfc.md)
gives the same conclusion in ZFC.
