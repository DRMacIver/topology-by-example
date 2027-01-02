---
name: 'The full transversal dichotomy with $\alpha_4$ and without $\alpha_3$ in ZFC'
kind: general
concerns:
  properties: [countably-infinite, t2, almost-discrete, frechet-urysohn, strongly-frechet-urysohn, alpha-4, alpha-3, full-transversal-dichotomy, partial-transversal-dichotomy]
  spaces: [labelled-almost-disjoint-space]
status: lean
lean: TopologyByExample.Alpha.Transversal.Coded.exists_space
---
## Statement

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

Take a [maximal almost-disjoint family with the thinning property](transversal-escaping-mad.md).
The [labelling construction](transversal-sliced-model.md) applied
to this family gives a topology on $\mathbb N$ with all the
stated properties. $\blacksquare$
