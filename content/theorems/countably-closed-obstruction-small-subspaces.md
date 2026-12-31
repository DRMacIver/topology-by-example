---
name: 'A common adherent point of countably closed sets survives in subspaces containing $\mathfrak c$ suitable points'
kind: general
concerns: {properties: [weight-at-most-c]}
status: lean
lean: TopologyByExample.SpreadClosure.seed_traces
---
## Statement

Call a set countably closed if it contains the closure of each of its
countable subsets. Suppose $X$ has
[weight at most $\mathfrak c$](../properties/weight-at-most-c.md) and
$(H_n)_{n\in\mathbb N}$ are countably closed subsets of $X$ whose closures
all contain $x$. There is $A\subseteq X$ of size at most $\mathfrak c$
such that for every $Y$ with $A\subseteq Y\subseteq X$ the point $x$
belongs to $Y$, each trace $H_n\cap Y$ is countably closed in the
subspace $Y$, and $x$ is in the closure of each trace in $Y$.

## Proof

Each $H_n$ has weight at most $\mathfrak c$. Take one point from
each nonempty member of a base of that size in $H_n$. Let $A$
contain just the selected points for all $n$, together with $x$.
The points selected in $H_n$ are dense in $H_n$, so $x$ is in their
closure, also in $Y$. If $S\subseteq H_n\cap Y$ is countable, then its
closure in $Y$ is $\overline S\cap Y\subseteq H_n\cap Y$. $\blacksquare$
