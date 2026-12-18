---
name: σ-compact topological groups satisfy the countable chain condition
kind: implication
hypotheses: [admits-topological-group-structure, sigma-compact]
conclusion: countable-chain-condition
status: lean
lean: TopologyByExample.GroupCellularity.ccc_of_sigmaCompact
---
## Statement

Every [σ-compact](../properties/sigma-compact.md) space that
[admits a topological group structure](../properties/admits-topological-group-structure.md)
satisfies the [countable chain condition](../properties/countable-chain-condition.md).

## Proof

Fix a compatible group structure on $G$. It suffices to show that only countably
many of a disjoint family of nonempty open sets can meet a fixed compact set $K$.
Indeed, countably many such $K$ cover $G$.

Index the sets meeting $K$ by $i\in I$ and choose $x_i\in O_i\cap K$.
By regularity of topological groups, choose a closed neighbourhood $W_i$
of the identity with $x_i W_i\subseteq O_i$.

Starting with $F_0=\varnothing$, form increasing finite sets $F_n\subseteq I$
so that for every $i\in I$ some $j\in F_{n+1}$ satisfies
$$x_j^{-1}x_i\in\bigcap_{k\in F_n} W_k.$$
To do so, cover $K$ by finitely many open sets on each of which all pairs
$b,c$ satisfy $b^{-1}c\in\bigcap_{k\in F_n} W_k$. Such a cover exists by
continuity of division and compactness. From every set containing any $x_j$,
add one such index $j$ to $F_n$.

Suppose $i$ lies outside $J=\bigcup_n F_n$. Choose $j_n\in F_{n+1}$
as above, and let $y\in K$ be a cluster point of $(x_{j_n})$.
For each $k\in J$ the closed set of points $z$ with $z^{-1}x_i\in W_k$
contains a tail of this sequence. Thus $a=y^{-1}x_i$ belongs to every $W_k$
with $k\in J$. Right translation by $a$ takes $y$ to $x_i\in O_i$, so
some $x_{j_n}a$ belongs to $O_i$. Yet $x_{j_n}a\in O_{j_n}$ and $j_n\ne i$.
This contradiction shows $I=J$, which is countable. $\blacksquare$
