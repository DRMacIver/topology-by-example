---
name: 'Failure of both transversal dichotomies in a product of $\aleph_1$ strongly Fréchet–Urysohn spaces'
kind: general
concerns:
  properties: [countable, t2, almost-discrete, strongly-frechet-urysohn, alpha-3, full-transversal-dichotomy, partial-transversal-dichotomy]
  operators: [product]
status: lean
lean: TopologyByExample.Alpha.RandomPrinciples.product
---
## Statement

Suppose some $D\subseteq\mathcal P(\mathbb N)$ satisfies
[arithmetic closure, domination and localisation](transversal-directed-events.md).
Assume also that
$$
 \mathfrak c=\aleph_2,\qquad \aleph_1<\mathfrak b,\qquad
 \operatorname{non}(\mathcal N)=\aleph_1,
$$
where $\mathfrak b$ is the [bounding number](bounding-dominating-splitting-numbers.md)
and $\operatorname{non}(\mathcal N)$ the
[uniformity number of the null ideal](transversal-directed-ideals.md).

There is a family $(Y_i)_{i\in I}$ with $|I|=\aleph_1$ of
[countable](../properties/countable.md) Hausdorff
[almost discrete](../properties/almost-discrete.md)
[strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md)
spaces, each with [$\alpha_3$](../properties/alpha-3.md) and the
[unrestricted full dichotomy](transversal-overlap.md), such that
the [full](../properties/full-transversal-dichotomy.md) and
[partial](../properties/partial-transversal-dichotomy.md) transversal
dichotomies fail at the same point of $\prod_{i\in I}Y_i$.

## Proof

Use the [ideals and strips given by the four hypotheses](transversal-directed-family.md).
For each ideal choose a sequence of upper bounds as there, and
use one system of strips and test indices throughout.

Take the [corresponding grids](transversal-directed-grid.md) as
the $Y_i$. They are countable Hausdorff almost discrete spaces.
Each ideal is groupwise dense and directed modulo finite sets for
families of size below $\mathfrak b$. Thus
[each grid has all three selection properties](transversal-directed-factors.md).
Since the ideals have only finite sets in common, the
[tuple of corners witnesses both failures](transversal-directed-mixed.md).
$\blacksquare$

In particular each factor satisfies both dichotomies. Restricting
the unrestricted full dichotomy to [disjoint rows](transversal-overlap.md)
gives the full dichotomy, and
[$\alpha_3$ gives the partial dichotomy](alpha-3-implies-partial-transversal-dichotomy.md).
$\blacksquare$
