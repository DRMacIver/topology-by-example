---
name: 'Convergence on a grid defined by successive function values'
kind: general
concerns:
  properties: [countable, t2, frechet-urysohn, almost-discrete, full-transversal-dichotomy, partial-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.Transversal.Band.converges_iff
---
## Statement

Let $D=\mathbb N^3$ and let $(f_i)_{i<\mathfrak b}$ be any family of
functions $\mathbb N\to\mathbb N$ indexed by the
[bounding number](bounding-dominating-splitting-numbers.md).
Call $A\subseteq D$ *good* if for every $i$ the set
$$
 \{n\mid \exists k,m,\ (n,k,m)\in A,\ k\le f_i(n),\ m>f_i(n+1)\}
$$
is finite. Thus for each $i$ and all sufficiently large $n$,
the bound $k\le f_i(n)$ forces the bound $m\le f_i(n+1)$ on points
of $A$.

Make all points of $D$ except $y=(0,0,0)$ isolated. A set $U$
containing $y$ is open exactly when $A\setminus U$ is finite
for every good $A$. A set *converges* to $y$ if every neighbourhood
of $y$ contains all but finitely many of its points.

In this topology a set converges to $y$ if and only if it is good.

## Proof

These open sets form a topology. The whole space is open. A union
containing $y$ has a member containing $y$. If $U$ and $V$ are
open and contain $y$, then $A\setminus(U\cap V)$ is the union
of two finite sets for each good $A$.

*Good sets converge.* Every neighbourhood of $y$ contains an open
one, which misses only finitely many points of each good set.

*Converging sets are good.* If $A$ fails the test at $i$, choose
one point $(n,k,m)\in A$ with $k\le f_i(n)$ and $m>f_i(n+1)$ at
each of infinitely many distinct positive $n$. Every good set meets
the chosen points at only finitely many $n$, hence in a finite set.
Their complement is an open neighbourhood of $y$ missing infinitely
many points of $A$. $\blacksquare$

## The resulting space

The grid $D$ is countable. The space is Hausdorff because each singleton
away from $y$ is both open and closed. The whole slice $n=1$ is good
and infinite, so $y$ is nonisolated and the space is
[almost discrete](../properties/almost-discrete.md).
It is [Fréchet–Urysohn](../properties/frechet-urysohn.md) by the
[criterion for topologies defined by converging sets](frechet-from-converging-sets.md).

For a [fast dominating scale](transversal-fast-scale.md) this
space satisfies both the
[full dichotomy with overlapping rows](transversal-band-full.md)
and the [partial transversal dichotomy](transversal-band-partial.md).
