---
name: The $\alpha$-properties after adjoining finitely many points
kind: general
concerns: {properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4]}
status: lean
lean: TopologyByExample.Alpha.finite_extension
---
## Statement

Let $X$ be a subspace of $Y$ with $Y\setminus X$ finite. Suppose every
point in $Y\setminus X$ is isolated or has only cofinite neighbourhoods.
Then $X$ and $Y$ have exactly the same properties among
[$\alpha_1$](../properties/alpha-1.md), [$\alpha_{1.5}$](../properties/alpha-1-5.md),
[$\alpha_2$](../properties/alpha-2.md), [$\alpha_3$](../properties/alpha-3.md)
and [$\alpha_4$](../properties/alpha-4.md).

## Proof

At a point of $X$, delete all added points from each of the given
countably infinite sets. Each remainder is still countably infinite
and converges to the same point in the subspace. Any required
disjointness is preserved. The resulting amalgamation in $X$ converges
in the extension. Each infinite intersection or nonempty intersection
required of it is preserved when the omitted points are restored to the
original sets. A finite remainder gains only finitely many points.

At an isolated point no infinite set converges. At a point with only
cofinite neighbourhoods, the union of the given sets converges and
meets even the strongest requirement. The converse follows from
[inheritance by subspaces](alpha-properties-hereditary.md). $\blacksquare$
