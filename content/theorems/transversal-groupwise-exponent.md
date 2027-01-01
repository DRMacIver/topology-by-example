---
name: 'A power indexed by the factors failing cofinite capture on every row'
kind: general
concerns:
  properties: [full-transversal-dichotomy, countably-infinite, t2, almost-discrete, frechet-urysohn, indiscrete]
  operators: [product]
status: lean
lean: TopologyByExample.Alpha.power_on_exceptions
---
## Statement

Suppose every $X_i$ satisfies the
[unrestricted full dichotomy](transversal-overlap.md) but
$X=\prod_{i\in I}X_i$ fails it. Suppose fewer than $\mathfrak b$
factors are [non-indiscrete](../properties/indiscrete.md).
Write $J$ for the set of indices where $X_i$ fails
[cofinite capture on every row](transversal-all-rows.md).

Then
$$
 \mathfrak g\le |J|<\mathfrak b,
$$
where $\mathfrak g$ is the [groupwise density number](transversal-groupwise-ideals.md)
and $\mathfrak b$ the [bounding number](bounding-dominating-splitting-numbers.md).
There is a Hausdorff [almost discrete](../properties/almost-discrete.md)
[Fréchet–Urysohn](../properties/frechet-urysohn.md) topology on
$\mathbb N$ such that the resulting space $Z$ satisfies the
unrestricted full dichotomy and $Z^J$ fails the
[full transversal dichotomy](../properties/full-transversal-dichotomy.md)
at the constant zero tuple.

## Proof

The failure gives a point of $X$, so $X$ is nonempty. In an
indiscrete space the whole space converges to any point and
contains all the rows. Thus every $i\in J$ indexes a non-indiscrete
factor, giving the upper bound. If $|J|<\mathfrak g$, the
[groupwise density criterion](transversal-groupwise-overlap.md)
would give the unrestricted dichotomy on $X$. This proves the
lower bound.

[Omit the factors with cofinite capture on every row](transversal-groupwise-omit.md).
The unrestricted dichotomy still fails on $\prod_{i\in J}X_i$
because the bound on non-indiscrete factors holds on the whole
product. The [power test](transversal-groupwise-test.md) applied
to this subproduct gives the required $Z$. $\blacksquare$

## At a specified point

Suppose instead that the unrestricted dichotomy fails at $x\in X$
and holds at each $x_i$. Assume fewer than $\mathfrak b$ of the
$x_i$ have a proper neighbourhood. Take $J$ to consist of those
$i$ where cofinite capture on every row fails at $x_i$. Then the
same bounds and the same conclusion about $Z^J$ hold.

Indeed, each $i\in J$ requires a proper neighbourhood at $x_i$,
giving $|J|<\mathfrak b$. The
[pointwise groupwise density criterion](transversal-groupwise-point.md)
forces $|J|\ge\mathfrak g$. After
[omitting the other coordinates](transversal-groupwise-omit-point.md),
the unrestricted dichotomy still fails at the restricted point.
Apply the [reduction at a product point](transversal-groupwise-reduction.md)
to that point and the index set $J$. $\blacksquare$
