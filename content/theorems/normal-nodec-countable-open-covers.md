---
name: 'Two disjoint families for countable covers of normal nodec spaces'
kind: general
concerns:
  properties: [normal, nodec]
status: lean
lean: TopologyByExample.NodecSpace.countable_disjoint_refinement
---
## Statement

Let $(U_i)_{i\in I}$ be a countable open cover of a
[normal](../properties/normal.md) [nodec](../properties/nodec.md) space.
There are two families $(V_i)$ and $(W_i)$ of open sets, each pairwise
disjoint, with $V_i\cup W_i\subseteq U_i$ for all $i$, such that the
two families together cover the space.

## Proof

Choose [pairwise disjoint open sets](open-cover-disjoint-dense-refinement.md)
$V_i\subseteq U_i$ with dense union. Its complement $B$ is closed and
nowhere dense. For each $i$ the set $B\cap U_i$ is nowhere dense,
hence closed. By normality take an open set $G_i$ with
$B\cap U_i\subseteq G_i\subseteq\overline{G_i}\subseteq U_i$.

Index the cover by distinct natural numbers and put
$$
W_i=G_i\setminus\bigcup_{j<i}\overline{G_j}.
$$
Only finitely many closed sets are removed at each step. Thus the $W_i$
are open and pairwise disjoint. Each $x\in B$ belongs to $G_i$ for the
first $i$ with $x\in U_i$. No earlier $\overline{G_j}$ contains $x$,
so $x\in W_i$. $\blacksquare$
