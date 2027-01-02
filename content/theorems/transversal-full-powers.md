---
name: 'Testing the full transversal dichotomy on powers below $\mathfrak h$'
kind: general
concerns:
  properties: [full-transversal-dichotomy, alpha-1, alpha-2]
  operators: [product, countable-power]
status: lean
lean: TopologyByExample.Alpha.full_power_iff
---
## Statement

Let $2\le |I|<\mathfrak h$, where $\mathfrak h$ is the
[distributivity number](alpha-half-products-below-distributivity.md).
For any space $X$, the power $X^I$ satisfies the
[full transversal dichotomy](../properties/full-transversal-dichotomy.md)
if and only if $X$ satisfies the
[unrestricted full dichotomy](transversal-overlap.md).

## Proof

*From $X$ to the power.* Apply the
[product theorem below $\mathfrak h$](transversal-small-overlap.md)
to the copies of $X$. This gives the unrestricted full dichotomy
on $X^I$, hence the full transversal dichotomy for disjoint rows.

*From the power to $X$.* Only $|I|\ge 2$ is needed here. Choose
distinct $i,j\in I$. Send $(u,v)\in X\times X$ to the point of
$X^I$ with value $v$ at $j$ and $u$ everywhere else. This map is
continuous coordinate by coordinate, and projection onto $i,j$
gives a continuous inverse on its image. The full transversal
dichotomy [passes to this subspace](subspace-full-transversal.md).
The [square criterion](transversal-full-square.md) now gives the
unrestricted full dichotomy on $X$. $\blacksquare$

## The countable power

Since [$\aleph_0<\mathfrak h$](transversal-small-overlap.md), the
following conditions are equivalent.

* $X$ satisfies the unrestricted full dichotomy.
* $X\times X$ satisfies the full transversal dichotomy.
* The [countable power](../operators/countable-power.md)
  $X^{\mathbb N}$ satisfies the full transversal dichotomy.

The equivalence with the square is the
[square criterion](transversal-full-square.md) and the equivalence
with the countable power is the theorem with $I=\mathbb N$.

If $X$ has [$\alpha_2$](../properties/alpha-2.md), these conditions
are also equivalent to [$\alpha_1$](../properties/alpha-1.md) on
$X$. Indeed, [$\alpha_1$ is equivalent to $\alpha_2$ together with the unrestricted full dichotomy](transversal-overlap.md).
$\blacksquare$

## Larger powers

The [criterion using groupwise density](transversal-groupwise-powers.md)
treats powers below both $\mathfrak b$ and $\mathfrak g$.
A [reduction to countable spaces](transversal-groupwise-test.md)
describes how a failure of preservation below $\mathfrak b$ would
already appear on a power of a Hausdorff Fréchet–Urysohn space with
one nonisolated point.

## Arbitrary powers

On [each power with at least two coordinates](transversal-fixed-power.md)
the full condition itself is equivalent to its unrestricted version
on the same power. This comparison places no bound on the exponent.
