---
name: 'The partial dichotomy can hold on the square and fail on the cube'
kind: general
concerns:
  properties: [partial-transversal-dichotomy, full-transversal-dichotomy, alpha-4, countably-infinite, t2, frechet-urysohn, almost-discrete]
  operators: [product]
status: lean
lean: TopologyByExample.Alpha.Transversal.FiniteCutoffs.exists_cube
---
## Statement

In ZFC there is a countably infinite Hausdorff
[Fréchet–Urysohn](../properties/frechet-urysohn.md)
[almost discrete](../properties/almost-discrete.md) space $X$
with the following properties.

* $X$ [fails $\alpha_4$](../properties/alpha-4.md) and has
  [cofinite capture on every row](transversal-all-rows.md).
* $X$ and $X\times X$ satisfy the
  [partial transversal dichotomy](../properties/partial-transversal-dichotomy.md).
* $X\times X\times X$ fails the partial transversal dichotomy.

## Proof

Take $k=3$ in the [theorem on finite powers](transversal-cutoff-powers.md).
This gives all the assertions about $X$ itself. Ordering the
coordinates identifies $X\times X$ and $X\times X\times X$
homeomorphically with the powers indexed by $\{0,1\}$ and
$\{0,1,2\}$ respectively. The former has fewer than $3$ coordinates
and satisfies the dichotomy. The latter has exactly $3$ coordinates
and fails it. These conclusions pass through the homeomorphisms
by [inheritance under embeddings](subspace-partial-transversal.md)
in both directions. $\blacksquare$
