---
name: 'Suitable decreasing $\omega_1$-sequences of closed sets give scattered subspaces whose closed sets are countable or cocountable'
kind: general
concerns: {properties: [locally-countable, scattered, cardinality-aleph-one]}
status: lean
lean: TopologyByExample.Independence.Captures.trace
---
## Statement

Suppose $p$ is a point of a [$T_1$](../properties/t1.md) space $X$
and $(E_\alpha)_{\alpha<\omega_1}$ is a decreasing family of closed sets
through $p$, each containing a point other than $p$. Suppose each
neighbourhood of $p$ contains some $E_\alpha$, and that
$p\in\overline A\setminus A$ implies $E_\alpha\subseteq\overline A$
for some $\alpha$.

Then $X\setminus\{p\}$ contains a [locally countable](../properties/locally-countable.md)
[scattered](../properties/scattered.md) subspace $S$ of
[size $\aleph_1$](../properties/cardinality-aleph-one.md) in which
each closed set is countable or has countable complement. Moreover $S$
can be formed by choosing one point from each nonempty set
$\bigcap_{\beta<\alpha}E_\beta\setminus E_\alpha$.

## Proof

For each index $i$ where possible choose one point $x_i$ which
belongs to all $E_j$ with $j<i$ but not to $E_i$. These indices are
unbounded, so there are $\aleph_1$ of them. Indeed, for any $\alpha$
choose $y\in E_\alpha\setminus\{p\}$.
Some member of the family misses $y$ by the neighbourhood condition
and $T_1$, so its first exit occurs after $\alpha$.

Let $S$ consist of the selected points. They are distinct, since each
point has only one first exit. None is $p$, which lies in every $E_i$.
For each $i$ the open
complement of $E_i$ contains only points of $S$ indexed at most $i$.
This provides countable neighbourhoods and isolates the first point
of every nonempty subset of $S$ from the others. For a relatively
closed $A\subseteq S$, if $p\notin\overline A$ then some $E_i$ misses
$A$, so $A$ is countable. Otherwise some $E_i$ lies in $\overline A$,
so $S\setminus A$ is countable. $\blacksquare$
