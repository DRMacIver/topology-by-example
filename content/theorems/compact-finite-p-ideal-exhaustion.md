---
name: 'Open exhaustions characterising the $P$-ideal property for compact-finite sets'
kind: general
concerns:
  properties: [k1-space, lindelof, compact]
status: lean
lean: TopologyByExample.CoverGames.compactFinite.directed_iff_exhaustion
---
## Statement

Let $X$ be [compactly coherent](../properties/k1-space.md) and
[Lindelöf](../properties/lindelof.md). Call a set *compact-finite*
if it meets each compact subset of $X$ in a finite set.
The compact-finite sets form a [$P$-ideal](compact-finite-p-ideal-dichotomy.md)
if and only if for every sequence $(D_n)$ of compact-finite sets
there is an increasing open cover $(U_m)$ of $X$ such that
$D_n\cap U_m$ is finite for every $n,m$.

## Proof

*From a bound to an exhaustion.* Suppose the ideal has the $P$-ideal property. Take a
compact-finite $B$ with $D_n\setminus B$ finite for every $n$.
Each point has a [neighbourhood meeting $B$ finitely](compact-finite-p-ideal-dichotomy.md).
Choose a countable subcover by such open neighbourhoods.
Taking increasing finite unions gives the desired cover, since
$D_n\cap U_m\subseteq(B\cap U_m)\cup(D_n\setminus B)$.

*From an exhaustion to a bound.* Put $B=\bigcup_n(D_n\setminus U_n)$. Each $D_n\setminus B$
is contained in the finite set $D_n\cap U_n$. Every compact $K$
lies in some $U_m$ by compactness and monotonicity. Thus $K\cap B$
is contained in the finite union of the finite sets $K\cap D_n$
for $n<m$. $\blacksquare$
