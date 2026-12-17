---
name: Indiscrete tail blow-up
arity: 1
lean: TopologyByExample.IndiscreteTailBlowUp {arg1}
notation: '\operatorname{Tail}({arg1})'
phrase: "the indiscrete tail blow-up of {arg1}"
---
## Definition

Let $X$ be a topological space that
[has a closed point](../properties/has-closed-point.md) $x_0$. Form the wedge
sum $W = X \vee [0, 1]$ by identifying $x_0$ with the endpoint $1 \in [0, 1]$,
and then replace the free endpoint $0 \in [0, 1]$ by an indiscrete pair
$\{0_a, 0_b\}$ carrying the topology induced by the retraction
$r : \operatorname{Tail}(X) \to W$ sending both $0_a$ and $0_b$ to $0$ and
fixing every other point. (If $X$ has no closed point, the construction defaults
to a one-point space.)

Every open set and every closed set of $\operatorname{Tail}(X)$ is saturated
with respect to $r$, while the glued point $x_0 = 1$ remains a closed point.

## Notes

When $X$ has a closed point, $\operatorname{Tail}(X)$ is never
[T₀](../properties/t0.md), never [injectively path connected](../properties/injectively-path-connected.md),
never [locally injectively path connected](../properties/locally-injectively-path-connected.md), never
[strongly connected](../properties/strongly-connected.md), never
[totally path disconnected](../properties/totally-path-disconnected.md), never
[hyperconnected](../properties/hyperconnected.md), never
[biconnected](../properties/biconnected.md), and never
[zero-dimensional](../properties/zero-dimensional.md). At the same time, it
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
