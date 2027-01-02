---
name: 'The labelled example when $\mathfrak d=\mathfrak c$'
kind: general
concerns:
  properties: [countably-infinite, t2, almost-discrete, frechet-urysohn, strongly-frechet-urysohn, alpha-4, alpha-3, full-transversal-dichotomy, partial-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.Transversal.Sliced.exists_space_of_dominating
---
## Statement

Assume the [dominating number](bounding-dominating-splitting-numbers.md)
$\mathfrak d$ equals the continuum $\mathfrak c$.

There is a [countably infinite](../properties/countably-infinite.md)
[Hausdorff](../properties/t2.md)
[almost discrete](../properties/almost-discrete.md)
[strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md)
space with [$\alpha_4$](../properties/alpha-4.md) and
[cofinite capture on every row](transversal-all-rows.md) at every
point, failing [$\alpha_3$](../properties/alpha-3.md). Thus it
satisfies the [unrestricted](transversal-overlap.md) and ordinary
[full transversal dichotomy](../properties/full-transversal-dichotomy.md)
and fails the [partial transversal dichotomy](../properties/partial-transversal-dichotomy.md).

## Proof

Use the [construction with the dominating number](transversal-dominating-mad.md).
The family contains infinitely many disjoint columns. Transport it to
$\mathbb N$ by a bijection, which preserves maximality, almost
disjointness and the thinning property. The
[labelling construction](transversal-sliced-model.md) gives the result. $\blacksquare$

The [construction by splitting codes](transversal-fourth-zfc.md)
gives the same conclusion in ZFC.
