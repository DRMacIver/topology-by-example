---
name: 'The first uncountable power can lose both transversal dichotomies below $\mathfrak b$'
kind: general
concerns:
  properties: [countably-infinite, t2, almost-discrete, frechet-urysohn, alpha-4, full-transversal-dichotomy, partial-transversal-dichotomy]
  operators: [product, countable-power]
status: lean
lean: TopologyByExample.Alpha.RandomPrinciples.both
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

There is a Hausdorff [almost discrete](../properties/almost-discrete.md)
[Fréchet–Urysohn](../properties/frechet-urysohn.md) topology on
$\mathbb N$ such that the space $Z$ [fails $\alpha_4$](../properties/alpha-4.md)
and satisfies the [unrestricted full dichotomy](transversal-overlap.md)
and the [partial transversal dichotomy](../properties/partial-transversal-dichotomy.md).

For every set $K$ each of the following is equivalent to
$|K|<\aleph_1$.

* $Z^K$ satisfies the [full transversal dichotomy](../properties/full-transversal-dichotomy.md).
* $Z^K$ satisfies the unrestricted full dichotomy.
* $Z^K$ satisfies the partial transversal dichotomy.

Whenever $|K|\ge\aleph_1$, the full and partial dichotomies both
fail at the constant zero tuple of $Z^K$.

## Proof

The [construction from the four hypotheses](transversal-directed-family.md)
gives $\aleph_1$ groupwise dense ideals on $\mathbb N$ with only
finite sets in common. Each admits upper bounds modulo finite sets
for families of size below $\mathfrak b$. It also gives a sequence
of eventual upper bounds for each ideal and a common system of strips
with two cofinal families.

Since $\aleph_1<\mathfrak b$, these data satisfy all the hypotheses
of the [theorem on simultaneous first failures](transversal-directed-threshold.md).
The space built on the almost disjoint branches there gives the
three equivalences and both failures at the stated tuples.
$\blacksquare$
