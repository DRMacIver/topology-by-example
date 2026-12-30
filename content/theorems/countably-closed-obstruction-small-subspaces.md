---
name: Preserving a common adherent point in small subspaces
kind: general
concerns: {properties: [weight-at-most-c, cardinality-c, countable-tightness]}
status: lean
lean: TopologyByExample.SpreadClosure.seed
---
## Statement

Suppose $X$ has [weight at most $\mathfrak c$](../properties/weight-at-most-c.md)
and contains pairwise disjoint countably closed sets $H_n$
whose closures all contain $x$. There is $A\subseteq X$ of size
at most $\mathfrak c$ such that every intermediate subspace
$A\subseteq Y\subseteq X$ retains the obstruction. The traces
$H_n\cap Y$ are countably closed in $Y$ and all have $x$ in their
closures there.

## Proof

Each $H_n$ has weight at most $\mathfrak c$. Take one point from
each nonempty member of a base of that size in $H_n$. Let $A$
contain just the selected points for all $n$, together with $x$.
The selected points in each $H_n$ still have $x$ in their closure
in $Y$, and countable closedness passes to the traces. $\blacksquare$
