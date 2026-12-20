---
name: Adherence to a decreasing family in dimension at most one
kind: general
concerns:
  properties: [dim-at-most-one, compact, countably-compact]
status: lean
lean: TopologyByExample.TailDimension.bounded_core_of_compact_points
---
## Statement

Let $X$ have [dimension at most one](../properties/dim-at-most-one.md).
Suppose each point has compact closure and every closed
[countably compact](../properties/countably-compact.md) subset is compact.
Let $(D_i)_{i\in I}$ be a decreasing family of closed sets with empty
intersection, where every finite subset of the partially ordered set $I$,
including the empty set, has a least upper bound. Put
$$
C=\bigcap_i\bigcap_{V\text{ open},\ D_i\subseteq V}\overline V.
$$
For every compact $K\subseteq X$, some $D_i$ misses
$\overline{K\cap C}$.

## Proof

Put $H=K\cap C$. Since $C$ is closed, $H$ is compact. Every compact
set misses some $D_i$, by taking a finite subcover by complements and
an upper bound of the indices. It therefore suffices to show that
$\overline H$ is countably compact.

*Contact with $H$.* Any three pairwise disjoint closed sets admit
open neighbourhoods with empty triple intersection. Indeed, shrink to
multiplicity at most two the cover consisting of the complements of
the three pairwise unions. Each closed set lies in only one member of
the cover, so it remains there after shrinking.

Write $P(x)=\overline{\{x\}}$. For $z\in\overline H$, some $c\in H$
satisfies $P(c)\cap P(z)\ne\varnothing$. Otherwise, for each $c\in H$
take $D_i$ missing $P(c)\cup P(z)$ and apply the preceding observation
to $P(c),P(z),D_i$. The neighbourhoods of $c$ and $z$ have intersection
disjoint from $C$, since it is open and misses a neighbourhood of $D_i$.
Finitely many of the neighbourhoods of $c$ cover $H$. The intersection
of the corresponding neighbourhoods of $z$ misses $H$, a contradiction.

*Choosing disjoint closed sets.* Suppose $\overline H$ is not
countably compact. Choose a sequence $z_n$ in $\overline H$ with no
cluster point there, hence none in $X$. The closed sets
$F_n=\overline{\{z_j:j\ge n\}}$ decrease to the empty set. Choose
$c_n\in H$ so that
$$
A_n=P(c_n)\cap P(z_n)\ne\varnothing.
$$
Then $A_n\subseteq F_n$, and each $A_n$ is compact as a closed subset
of $P(c_n)$. Each $A_n$ therefore misses a tail of the family.
Passing to a subsequence, take the $A_n$ pairwise disjoint. Every
subunion is closed since the family is locally finite.

*Thinning the sequence.* For $c\in C$, call an open set $V$
*small at $c$* if it contains no intersection $U\cap W$ where $U$
is an open neighbourhood of $c$ and $W$ is open and contains some $D_i$.
Of any three open sets with empty triple intersection, one is small
at $c$. Otherwise intersect the three neighbourhoods $U$ and the
three sets $W$ separately. The latter intersection contains some
$D_i$, so its closure contains $c$, forcing the two intersections
to meet.

Choose the first remaining index $n$ and split the later indices into
three infinite parts. The three corresponding unions of $A_j$ are
pairwise disjoint and closed. Expand them to open sets with empty triple
intersection. Retain the later indices in a part whose expansion is
small at $c_n$, and repeat. Relabel the chosen subsequence in order.
This gives open $V_j$ small at $c_j$ with $A_k\subseteq V_j$ for all
$k>j$. Choose an open $W_k$ containing $A_k$ inside every $V_j$ for
$j<k$ and disjoint from some $D_{i_k}$. This is possible since $A_k$
is compact and only finitely many $V_j$ are prescribed.

*Excluding a cluster point.* By compactness of $H$, the sequence $c_j$
has a cluster point $c\in H$. Its compact point closure $P(c)$ misses
some $D_i$ and all $A_j$ for $j\ge l$ for some $l$. Thus the closed sets
$$
P(c),\qquad \bigcup_{j\ge l} A_j,\qquad D_i\setminus\bigcup_k W_k
$$
are pairwise disjoint. Choose open neighbourhoods $U,O,Q$ of these
sets with empty triple intersection. Take $j\ge l$ with $c_j\in U$.
Then $c_j\in O$ as well, since $O$ meets $P(c_j)$.

Choose $r$ above $i$ and all $i_k$ for $k\le j$. Then $D_r$ misses
$W_k$ for $k\le j$, and every later $W_k$ lies in $V_j$. Hence
$D_r\subseteq Q\cup V_j$. But
$$
(U\cap O)\cap(Q\cup V_j)\subseteq V_j,
$$
contrary to smallness at $c_j$. This proves countable compactness of
$\overline H$ and hence the assertion. $\blacksquare$
