---
name: Compact sets meet only finitely many rows
order: 1
status: lean
lean: TopologyByExample.GenericRows.compact_iff
---
## Statement

A subset $K$ is compact if and only if there is an $n\in\mathbb N$
such that every row meeting $K$ has index at most $n$.

## Proof

*A bound on the indices gives compactness.* The empty set is compact.
For $K\ne\varnothing$ take a nonempty member of a cover of $K$ by
open sets in $X$.
It contains $p$ and misses only finitely many points in each of the
first $n+1$ rows. Thus only finitely many points of $K$ remain to be
covered, giving a finite subcover.

*Compactness gives a bound on the indices.* For each $i$ with
$R_i\cap K\ne\varnothing$ choose $(i,f(i))\in K$ and take $f(i)=0$
on the other rows. For $n\in\mathbb N$ put
$$
U_n=X\setminus\{(i,f(i)):i>n\}.
$$
These sets are open since they contain $p$ and omit at most one point
of each row. They increase to the whole space, so if $K$ is compact it
lies in some $U_n$. For $i>n$ the point $(i,f(i))$ is missing from
$U_n$, and consequently $R_i\cap K=\varnothing$. $\blacksquare$
