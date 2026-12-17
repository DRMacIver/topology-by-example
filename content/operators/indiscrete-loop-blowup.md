---
name: Indiscrete loop blow-up
arity: 1
lean: TopologyByExample.IndiscreteLoopBlowUp {arg1}
notation: '\operatorname{Loop}({arg1})'
phrase: "the indiscrete loop blow-up of {arg1}"
---
## Definition

Let $X$ be a topological space that
[has a closed point](../properties/has-closed-point.md) $x_0$. Form the wedge
sum $W = X \vee S^1$ by identifying $x_0$ with the point $1 \in S^1$, and then
replace the antipodal point $-1 \in S^1$ by an indiscrete pair
$\{(-1)_a, (-1)_b\}$ carrying the topology induced by the retraction
$r : \operatorname{Loop}(X) \to W$ sending both $(-1)_a$ and $(-1)_b$ to $-1$
and fixing every other point. (If $X$ has no closed point, the construction
defaults to a one-point space.)

Every open set and every closed set of $\operatorname{Loop}(X)$ is saturated
with respect to $r$, while the glued point $x_0 = 1$ remains a closed point.

## Notes

When $X$ has a closed point, $\operatorname{Loop}(X)$ is never
[T₀](../properties/t0.md), never
[locally injectively path connected](../properties/locally-injectively-path-connected.md), never
[strongly connected](../properties/strongly-connected.md), never
[totally path disconnected](../properties/totally-path-disconnected.md), never
[hyperconnected](../properties/hyperconnected.md), never
[biconnected](../properties/biconnected.md), and never
[zero-dimensional](../properties/zero-dimensional.md). Unlike the
[indiscrete tail blow-up](indiscrete-tail-blowup.md), it preserves and reflects
[injective path connectedness](../properties/injectively-path-connected.md), because the two copies of
$-1$ can be joined injectively by travelling all the way around $S^1$. It also
preserves and reflects [regularity](../properties/regular.md),
[complete regularity](../properties/completely-regular.md),
[normality](../properties/normal.md),
[complete normality](../properties/completely-normal.md),
[perfect normality](../properties/perfectly-normal.md),
[connectedness](../properties/connected.md),
[path connectedness](../properties/path-connected.md),
[local connectedness](../properties/locally-connected.md),
[local path connectedness](../properties/locally-path-connected.md), and
[countable metacompactness](../properties/countably-metacompact.md).
