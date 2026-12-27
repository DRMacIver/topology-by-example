---
name: An open cover with intermediate indices
kind: general
concerns:
  properties: [normal]
status: lean
lean: TopologyByExample.WeaklyInfiniteDimensionalSpace.intermediate_cover
---
## Statement

Let $(U_i)_{i\in\mathbb N}$ be a locally finite open cover of a
[normal space](../properties/normal.md) $X$. There is an open cover
$(V_i)_{i\in\mathbb N}$ such that

* $V_i\cap V_j=\varnothing$ whenever $|i-j|>1$,
* each $x\in V_i$ belongs to $U_j\cap U_k$ for some $j\le i\le k$.

## Proof

Shrink the cover to closed sets $K_i\subseteq U_i$. To see that this
is possible, replace the sets one at a time by open sets with closure
in the original member. At each step the points covered by no other
current member form a closed set inside the member being replaced, so
normality allows the replacement while retaining the cover. Each point
is in only finitely many original sets and hence is still covered at
the end. Take the closures for the $K_i$.

Put $F_0=K_0$. Inductively choose $W_i$ open with
$$
F_i\subseteq W_i\subseteq\overline{W_i}\subseteq\bigcup_{j\le i}U_j,
\qquad F_{i+1}=\overline{W_i}\cup K_{i+1}.
$$
Normality permits each choice, since the recursion keeps $F_i$ closed
and inside the indicated union.

Set $V_i=W_i\setminus\bigcup_{j<i}F_j$. Each point lies in $V_i$
for the first $i$ with $x\in W_i$. Moreover, $W_i\subseteq F_{i+1}$
makes $V_i$ disjoint from every $V_j$ with $j>i+1$. A point of $V_i$
lies in some $U_j$ with $j\le i$ by the choice of $W_i$. It belongs
to some $K_k$, and $K_k\subseteq F_k$ forces $k\ge i$. $\blacksquare$
