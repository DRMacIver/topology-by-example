---
name: 'Shrinking two open sets to be disjoint near a compact set'
kind: general
concerns:
  properties: [dim-at-most-one, compact]
status: lean
lean: TopologyByExample.TailDimension.split_tail
---
## Statement

Let $X$ have [dimension at most one](../properties/dim-at-most-one.md)
and let $K\subseteq X$ be [compact](../properties/compact.md).
Fix decreasing closed sets $D_n$ with empty intersection. Put
$$
C=\bigcap_n\bigcap_{T\text{ open},\ D_n\subseteq T}\overline T.
$$
Call a set bounded for this sequence if it misses some $D_n$.
Suppose $\overline{K\cap C}$ is bounded.

There is an $n$ with the following property. If $B\subseteq D_n$ is
closed in $X$ and $U,V$ are open sets covering $B$ with $B\setminus V$
bounded, there are open $P\subseteq U$ and $Q\subseteq V$ covering $B$
such that $P\cap Q$ misses an open neighbourhood of $K$.

## Proof

Write $F=\overline{K\cap C}$. For every open $O$ containing $F$ there
is an open $T$ containing some $D_j$ such that $\overline T$ misses
$K\setminus O$. Indeed, each point of $K\setminus O$ misses the closure
of some open set containing a term of the sequence. Compactness gives
finitely many such sets. Take their intersection.

First require $B$ to be bounded as well. If the conclusion fails, choose
counterexamples $(B_i,U_i,V_i)$ with the $B_i$ contained in successive
disjoint bands $D_{m_i}\setminus D_{m_{i+1}}$, starting beyond $F$.
This is possible
since each $B_i$ is bounded. Every point has a neighbourhood meeting only
finitely many bands. Hence $B_*=\bigcup_i B_i$ is closed, as are the
unions of the closed sets $B_i\setminus U_i$ and $B_i\setminus V_i$.

Cover $X$ by
$$
X\setminus B_*,\quad
X\setminus\left(F\cup\bigcup_i(B_i\setminus U_i)\right),\quad
X\setminus\left(F\cup\bigcup_i(B_i\setminus V_i)\right).
$$
Shrink this cover to an open cover $O,P,Q$ with no triple intersection.
Then $F\subseteq O$. Intersect $P,Q$ with $T$ as above. They are now
disjoint on the neighbourhood $O\cup(X\setminus\overline T)$ of $K$
and cover $B_i$ for every sufficiently large $i$. Intersect them further
with $U_i,V_i$ respectively. They still cover $B_i$, a contradiction.

Choose $n$ as just proved and large enough that $D_n$ misses $F$.
For general $B$, the three closed sets $F,B\setminus V,D_j$ are
pairwise disjoint for sufficiently large $j$. They have open
neighbourhoods $O,P_0,Q_0$ with no triple intersection. To see this,
cover $X$ by the complements of the three pairwise unions and shrink
to multiplicity at most two. Intersect $Q_0$ with $T$ as before, so
$P_0,Q_0$ are disjoint near $K$ and $Q_0$ still contains a late term.
Then $B\setminus(Q_0\cap V)$ is closed and bounded. Apply the first part
there to $P_0\cap U,V$ and add $Q_0\cap V$ back to the second open set. $\blacksquare$
