---
name: 'Separating the unrestricted full dichotomy from cofinite capture on every row'
kind: general
concerns:
  properties: [full-transversal-dichotomy, partial-transversal-dichotomy, alpha-3, alpha-2, countable, t2, almost-discrete, strongly-frechet-urysohn]
  operators: [countable-power]
axioms: [pseudo-intersection-number-continuum]
status: lean
lean: TopologyByExample.Alpha.Transversal.AllRowsExample.exists_space
---
## Statement

Assume [$\mathfrak p=\mathfrak c$](../axioms/pseudo-intersection-number-continuum.md).
There is a [countable](../properties/countable.md)
[Hausdorff](../properties/t2.md)
[almost discrete](../properties/almost-discrete.md) space $X$
such that both $X$ and its [countable power](../operators/countable-power.md)
are [strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md).
The space satisfies the [unrestricted full dichotomy](transversal-overlap.md),
the [partial transversal dichotomy](../properties/partial-transversal-dichotomy.md)
and [$\alpha_3$](../properties/alpha-3.md). It
[fails $\alpha_2$](../properties/alpha-2.md) and
[fails cofinite capture on every row](transversal-all-rows.md).

Explicitly, at some point $x$ of $X$ there are countably infinite
sets $S_n$ converging to $x$ such that for every choice of infinite
$T_n\subseteq S_n$ a set converging to $x$ meets all the $T_n$.
For every set $A$ converging to $x$ there is some $n$ with
$S_n\setminus A$ infinite.

## Proof

The unrestricted full dichotomy gives cofinite capture on
infinitely many rows whenever every thinning admits a converging
set meeting all its rows. To see why a single converging set
may fail to capture every row at once, take the
[space with a disjoint array witnessing this failure](transversal-all-rows-point.md)
at its unique nonisolated point. At that point the unrestricted
full dichotomy and $\alpha_3$ hold, and $\alpha_2$ fails.
No countably infinite set converges to an isolated point since
the singleton is a neighbourhood. Thus the two positive assertions
hold throughout $X$, and the failures at the distinguished point
give the stated failures in $X$.

Property $\alpha_3$ gives the
[partial transversal dichotomy](alpha-3-implies-partial-transversal-dichotomy.md)
and [implies $\alpha_4$](alpha-3-implies-alpha-4.md).
The space is [Fréchet–Urysohn](../properties/frechet-urysohn.md),
so [the addition of $\alpha_4$ makes it strongly Fréchet–Urysohn](frechet-urysohn-alpha-4-implies-strongly-frechet-urysohn.md).
The construction already gives this property for its countable
power. $\blacksquare$

## Why increasing unions do not give capture on every row

The unrestricted full dichotomy allows overlapping rows. Given
the $S_n$ above, form the rows $U_i=\bigcup_{n\le i}S_n$.
These are countably infinite and converge to $x$ by finite
unions. If a converging set contained almost all of $U_i$
for infinitely many $i$, it would contain almost all of every
$S_n$, by taking such an $i\ge n$. The
[argument using $\alpha_2$](transversal-overlap.md) works
because $\alpha_2$ supplies a converging set meeting
every row of any thinning of $(U_i)$.

In this example one can see directly how that hypothesis fails.
The $S_n$ are the columns of a
[matrix with sublinear column sizes](transversal-sublinear-matrix.md).
List each $n$ in order, repeating it $n+1$ times. At position $i$
the listed number $n$ is at most $i$. Partition each $S_n$ into
$n+1$ infinite pieces and use a different piece at each of
its appearances. This gives a thinning of $(U_i)$ since
$S_n\subseteq U_i$ at each such appearance.

Any set meeting all the thinned rows has at least $n+1$ points
in $S_n$ for every $n$. The sublinear bound for $k=1$ requires
at most $n$ points in $S_n$ on a set of labels belonging to the
ultrafilter. Every set converging to the corner obeys that bound,
so none meets all the thinned rows. $\blacksquare$
