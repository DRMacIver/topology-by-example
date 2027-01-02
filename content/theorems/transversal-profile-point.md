---
name: 'Realising seven global selection properties at a single point'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4, full-transversal-dichotomy, partial-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.Transversal.global_point
---
## Statement

For every space $X$ there are a space $Y$ and a point $y\in Y$
such that, for each of
[$\alpha_1$](../properties/alpha-1.md),
[$\alpha_{1.5}$](../properties/alpha-1-5.md),
[$\alpha_2$](../properties/alpha-2.md),
[$\alpha_3$](../properties/alpha-3.md),
[$\alpha_4$](../properties/alpha-4.md) and the
[full](../properties/full-transversal-dichotomy.md) and
[partial](../properties/partial-transversal-dichotomy.md)
transversal dichotomies, the local condition at $y$ holds if and
only if $X$ has the property.

## Proof

If $X$ is empty, all seven properties hold vacuously. Take $Y$
to be a one-point space, where there are no countably infinite
input sets.

Otherwise choose $x\in X$ [witnessing every failure among the five
$\alpha$-properties](alpha-profile-point.md). If the full dichotomy
fails on $X$, choose a point $a$ where it fails. If it holds, put
$a=x$. Likewise choose $b$ witnessing failure of the partial dichotomy
when it fails, and put $b=x$ otherwise.

Every property of $X$ holds locally at all three points. Conversely,
each property missing from $X$ fails at one of them. Use the
[union of two axes](transversal-axes.md) first with $x$ and $a$,
then with the resulting point and $b$. At the last point a condition
holds precisely when it holds at all three original points, which
gives the assertion. $\blacksquare$
