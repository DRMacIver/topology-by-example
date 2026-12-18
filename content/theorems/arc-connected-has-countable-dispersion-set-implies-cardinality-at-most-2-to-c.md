---
name: A cardinal bound for arc-connected spaces with a countable dispersion set
kind: implication
hypotheses: [arc-connected, has-countable-dispersion-set]
conclusion: cardinality-at-most-2-to-c
status: lean
lean: TopologyByExample.ArcDispersionTraces.bound
---
## Statement

Every [arc-connected](../properties/arc-connected.md) space $X$ with a
[countable dispersion set](../properties/has-countable-dispersion-set.md)
has [cardinality at most $2^{\mathfrak c}$](../properties/cardinality-at-most-2-to-c.md).

## Proof

Let $D$ be a countable dispersion set. To each $x\in X$ assign
$$
\mathcal F_x=\{U\cap D: U\text{ is open in } X,\ x\in U\}.
$$
There are at most $2^{\mathfrak c}$ such families.

For distinct $x,y$ choose an embedded arc $A$ joining them. Since the
arc has the subspace topology, there are open neighbourhoods $U$ of
$x$ and $V$ of $y$ with $U\cap V\cap A=\varnothing$. Every open
neighbourhood of $x$ meets $D$ on $A$, since otherwise a nondegenerate
initial segment would lie in the totally disconnected set $X\setminus D$.

If $\mathcal F_x=\mathcal F_y$, some open neighbourhood $W$ of $x$
satisfies $W\cap D=V\cap D$. But $U\cap W$ then misses $D$ on $A$.
This contradiction proves injectivity. $\blacksquare$
