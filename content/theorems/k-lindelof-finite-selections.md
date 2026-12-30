---
name: 'A compact bound on simultaneous finite selections obstructs k-Lindelöfness'
kind: general
concerns:
  properties: [compact, k-lindelof]
status: lean
lean: TopologyByExample.FiniteRows.countable_of_finite_selections
---
## Statement

Let $X$ be [k-Lindelöf](../properties/k-lindelof.md).
Suppose $x_i\colon\mathbb N\to X$, for $i\in I$, are sequences satisfying
the following conditions.

* Each tail $T_i(n)=\{x_i(m):m\ge n\}$ is closed.
* Each sequence is eventually outside every compact set.
* For every choice of finite sets $F_i\subseteq\mathbb N$,
  a single compact subset of $X$ contains all the $x_i[F_i]$.

Then $I$ is countable. The sequences need not be disjoint.

## Proof

Suppose $I$ is uncountable. After restricting to an uncountable
subfamily we may give each index a distinct infinite binary sequence
$c_i$. The last condition passes to subfamilies by taking empty
selections on the other indices.

For each $i\ne j$ choose a position $d(i,j)$ at which $c_i$ and $c_j$
disagree. Use the open sets
$$
U_{ij}=X\setminus\bigl(T_i(d(i,j))\cup T_j(d(i,j))\bigr).
$$
All are proper. Given a compact $K$, choose $k_i$ so that $T_i(k_i)$
misses $K$. There are only countably many finite binary strings.
Two distinct indices $i,j$ have equal initial strings of lengths $k_i$
and $k_j$. This gives $k_i=k_j\le d(i,j)$, hence $K\subseteq U_{ij}$.

Take any countable subfamily and fix a representing pair for each of
its members. Give the indices occurring in these pairs distinct natural
number ranks. For each pair mark $d(i,j)$ at the endpoint of higher
rank. Each index receives only finitely many marks, since it has only
finitely many predecessors. The third hypothesis now gives a compact
set containing every marked term. For each chosen $U_{ij}$ this compact
set meets one of the two omitted tails, so the subfamily fails to be
a k-cover. $\blacksquare$
