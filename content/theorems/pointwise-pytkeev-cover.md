---
name: A cover criterion for the Pytkeev property of pointwise convergence
kind: general
concerns:
  operators: [pointwise-function-space]
  properties: [pytkeev, metrizable]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.pytkeev_of_refinements
---
## Statement

Let $\mathcal Q$ be a family of open subsets of $X$. Suppose that
whenever $C\subseteq U$ with $C$ closed and $U$ open there is a
$V\in\mathcal Q$ with $C\subseteq V\subseteq U$. Suppose also that
each [$\omega$-cover](gamma-and-omega-covers.md) of $X$ by members of
$\mathcal Q$ admits a sequence of infinite subfamilies whose
intersections form an $\omega$-cover.

For every metrizable $Y$, the
[pointwise function space](../operators/pointwise-function-space.md)
$C_p(X,Y)$ has the [Pytkeev property](../properties/pytkeev.md).

## Proof

Fix a compatible metric $d$ on $Y$ and a point
$f\in\overline A\setminus A$ for $A\subseteq C_p(X,Y)$.
Every neighbourhood of $f$ meets $A$ in infinitely many points.
Otherwise one could delete these finitely many points and obtain
a neighbourhood disjoint from $A$, since the function space is
[$T_1$](pointwise-function-space-t1.md).

Fix a radius $r>0$. For each $g\in A$ choose $V_g\in\mathcal Q$ with
$$
\{x:d(g(x),f(x))\le r/2\}\subseteq V_g
\subseteq\{x:d(g(x),f(x))<r\}.
$$
Each finite $F\subseteq X$ lies in $V_g$ for infinitely many $g$,
by testing on $F$ with tolerance $r/2$.

If infinitely many $g$ have $V_g=X$, collect them in one infinite
subset of $A$. Otherwise discard the finitely many such $g$. The
remaining sets $V_g$ form an $\omega$-cover. Take the infinite
subfamilies in the hypothesis. For each one collect all $g$ whose
$V_g$ belongs to it. Each resulting set of functions is infinite,
since its members represent infinitely many distinct sets $V_g$.

In either case there are countably many infinite subsets of $A$
such that for every finite $F$ some one subset consists entirely of
functions agreeing with $f$ on $F$ to within $r$. Combine these
families for $r=1,1/2,1/3,\ldots$. Every neighbourhood of $f$
contains a test on finitely many coordinates with some such tolerance,
so it contains one of the resulting subsets. $\blacksquare$
