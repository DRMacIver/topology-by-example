---
name: 'Testing product failures by powers of a single countable space'
kind: general
concerns:
  properties: [full-transversal-dichotomy, countably-infinite, t2, almost-discrete, frechet-urysohn]
  operators: [product]
status: lean
lean: TopologyByExample.Alpha.unrestricted_product_failure_iff_countable_power
---
## Statement

For any index set $I$ the following existence statements are
equivalent.

1. There are spaces $X_i$ for $i\in I$ satisfying the
   [unrestricted full dichotomy](transversal-overlap.md) whose
   product fails that dichotomy.
2. There is a Hausdorff [almost discrete](../properties/almost-discrete.md)
   [Fréchet–Urysohn](../properties/frechet-urysohn.md) topology on
   $\mathbb N$ such that the resulting space $Z$ satisfies the
   unrestricted full dichotomy and $Z^I$ fails the
   [full transversal dichotomy](../properties/full-transversal-dichotomy.md)
   at the constant zero tuple.

## Proof

*From a power to a product.* Take every factor equal to $Z$.
Failure on disjoint rows at even one point rules out the
unrestricted dichotomy on the product.

*From a product to a power.* Choose a point of failure $x$ in the
product. The unrestricted dichotomy holds at every $x_i$. If
$|I|<\mathfrak b$, the [bounding number](bounding-dominating-splitting-numbers.md),
apply the [reduction at a product point](transversal-groupwise-reduction.md).

If $|I|\ge\mathfrak b$, use a
[convergent sequence with its limit](../spaces/opc-discrete-naturals/index.md).
On $\mathbb N$ isolate the positive integers and give $0$ the
cofinite neighbourhoods containing it. Each positive singleton is
clopen, so this space is Hausdorff, and $0$ is its unique
nonisolated point. Any set whose closure adds $0$ is infinite, and
its enumeration without repetitions converges to $0$. This proves
the Fréchet–Urysohn property.

The whole space converges as a set to $0$, giving cofinite capture
on every row there. No infinite row converges to an isolated point.
Thus the unrestricted dichotomy holds. At the constant zero tuple
every coordinate has a proper neighbourhood, so the
[local product obstruction](transversal-groupwise-obstruction.md)
gives the required failure. $\blacksquare$

## Asking for failure on disjoint rows

The same power test is equivalent to the existence of an
$I$-indexed product of spaces satisfying the unrestricted full
dichotomy whose product fails the full dichotomy on disjoint rows.
Such a product satisfies the first existence statement above, so
the theorem supplies the power. Conversely, the power itself gives
the required product. $\blacksquare$
