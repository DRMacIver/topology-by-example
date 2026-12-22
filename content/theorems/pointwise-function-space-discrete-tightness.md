---
name: Boolean functions on an uncountable discrete space
kind: general
concerns: {properties: [discrete, t1, countable-tightness, compact, frechet-urysohn]}
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.not_countablyTight_of_discrete
---
## Statement

For an uncountable [discrete](../properties/discrete.md) space $X$
and a [$T_1$](../properties/t1.md) space $Y$ with at least two points,
the [pointwise function space](../operators/pointwise-function-space.md)
$C_p(X,Y)$ fails to have [countable tightness](../properties/countable-tightness.md).

In particular, for the discrete two-point space $2$, the Boolean function
space $C_p(X,2)$ is a compact $k$-space which is not
[Fréchet–Urysohn](../properties/frechet-urysohn.md).

## Proof

Since $X$ is zero-dimensional, countable tightness would make $X$
[$\omega$-Lindelöf](pointwise-function-space-omega-zero-dimensional.md).
In particular $X$ would be [Lindelöf](omega-lindelof-finite-powers.md),
contrary to the cover by singletons.

For $Y=2$ the function space is [compact](pointwise-function-space-compact-discrete.md),
so testing closedness on compact subspaces includes the whole space.
Every Fréchet–Urysohn space is sequential and therefore has
[countable tightness](sequential-implies-countable-tightness.md).
$\blacksquare$
