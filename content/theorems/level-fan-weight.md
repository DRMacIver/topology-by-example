---
name: A lower bound for the weight of a fan over a discrete subspace
kind: general
concerns:
  properties: [weight-at-most-c, discrete]
status: lean
lean: TopologyByExample.LevelFan.card_lt_basis
---
## Statement

Given a subset $D$ of a space $X$, form a fan
$$
F(X,D)=\{p\}\sqcup(\mathbb N\times X).
$$
A set $U$ is open if its trace on each level $\{n\}\times X$ is open
in that copy of $X$ and, whenever $p\in U$, each $d\in D$ satisfies
$(n,d)\in U$ for all sufficiently large $n$. The threshold may depend
on $d$.

If $D$ is [discrete](../properties/discrete.md) in the subspace topology,
every base of $F(X,D)$ has cardinality strictly greater than $|D|$.
In particular, if $|D|=\mathfrak c$, the fan has
[weight greater than $\mathfrak c$](../properties/weight-at-most-c.md).

## Proof

The open sets form a topology since the intersection of two tails
contains a tail. Suppose there is a base of cardinality at most $|D|$.
Assign distinct $d_B\in D$ to its members $B$ containing $p$. For each
such $B$ choose $n_B$ with $(n_B,d_B)\in B$.

For every $n$ choose an open set $U_n\subseteq X$ with
$$
U_n\cap D=D\setminus\{d_B:n_B=n\}.
$$
This is possible since $D$ is discrete in the subspace topology.
Then $\{p\}\cup\bigcup_n(\{n\}\times U_n)$ is open, since it omits
at most one point of each column $\mathbb N\times\{d\}$ for $d\in D$.
It contains none of the basic neighbourhoods $B$ of $p$, a
contradiction. $\blacksquare$
