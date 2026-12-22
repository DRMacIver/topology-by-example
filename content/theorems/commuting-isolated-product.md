---
name: Controlling isolated points in a product with a generic point in one factor
kind: general
concerns: {properties: [artinian, finite, has-generic-point, has-isolated-point]}
status: lean
lean: TopologyByExample.MarkedFibres.InfiniteBase.controlled_isolated_prod
---
## Statement

Let $Y$ be an infinite [Artinian](../properties/artinian.md) space
with a [generic point](../properties/has-generic-point.md).
For every space $X$, each isolated point of $X\times Y$ is
[controlled](commuting-marked-indiscrete-fibres.md). Thus some point
of the product, neither isolated nor closed, has stabilizer contained
in that of the isolated point.

## Proof

Write $(x,y)$ for the isolated point. Each coordinate is isolated,
as seen by restricting to a section. Hence $y$ is the generic point.
Choose $z$ in $Y$ neither isolated nor closed, possible because the
set of isolated and closed points is finite. Then $(x,z)$ is also
neither isolated nor closed. It lies in the closure of $(x,y)$.
Any isolated point with this property has second coordinate $y$
and first coordinate $x$, since $\{x\}\times Y$ is open.
Thus fixing $(x,z)$ forces a homeomorphism to fix $(x,y)$.
$\blacksquare$
