---
name: Countable order in refining covers and the measurable cardinal bound
kind: general
concerns:
  properties: [gdelta-points, closed-discrete-continuum, meta-lindelof, submetacompact, below-measurable]
status: lean
lean: TopologyByExample.BelowMeasurable.of_gdelta_layers
---
## Statement

Let $X$ have [$G_\delta$ points](../properties/gdelta-points.md)
and [no closed discrete subset of size $\mathfrak c$](../properties/closed-discrete-continuum.md).
Suppose every open cover has a sequence of open refining covers
$\mathcal V_n$ such that for every $x\in X$ there is an $n$ for which
$x$ belongs to at most countably many members of $\mathcal V_n$.
Then $X$ has [cardinality below every measurable cardinal](../properties/below-measurable.md).

## Proof

Suppose $\mathcal F$ is a free countably complete ultrafilter on $X$.
Whenever a member of $\mathcal F$ is covered by at most $\mathfrak c$
sets, one of them belongs to $\mathcal F$. Indeed, assign each point of
that member a covering set containing it, coding the sets by distinct
binary sequences. For each coordinate, one bit occurs on a member of
$\mathcal F$. Intersecting these countably many members gives a member
on which the assigned set is constant.

Every point has an open neighbourhood outside $\mathcal F$, since
otherwise the intersection of countably many neighbourhoods would put
a singleton in $\mathcal F$. Choose such a cover and take refining
covers as in the statement. For some $n$, the set $T$ of points lying
in only countably many members of $\mathcal V_n$ belongs to $\mathcal F$.

Choose a maximal subset $D$ of $T$ meeting each member of
$\mathcal V_n$ in at most one point. Such a set exists by Zorn's
lemma since unions of chains retain this property. It is closed and
discrete. Indeed, each point of $X$ has a neighbourhood meeting $D$ in
at most one point, and $X$ is [$T_1$](gdelta-points-implies-t1.md),
so a point outside $D$ can also avoid that one point.

By maximality, the members of $\mathcal V_n$ meeting $D$ cover $T$.
There are at most $\mathfrak c$ such members since $|D|<\mathfrak c$
and each point of $D$ has countable order in $\mathcal V_n$.
One of them must therefore belong to $\mathcal F$, contradicting
the choice of the original cover. $\blacksquare$
