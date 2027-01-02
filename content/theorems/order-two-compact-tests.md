---
name: 'An order-two shrinking on an increasing sequence of compact sets'
kind: general
concerns:
  properties: [dim-at-most-one, compact]
status: lean
lean: TopologyByExample.TailDimension.sequential_shrinking
---
## Statement

Let $X$ have [dimension at most one](../properties/dim-at-most-one.md).
Let $\varnothing=K_0\subseteq K_1\subseteq\cdots$ be
[compact](../properties/compact.md) subsets of $X$.
For each decreasing sequence $(D_n)$ of closed sets with empty
intersection, put
$$
C=\bigcap_n\bigcap_{T\text{ open},\ D_n\subseteq T}\overline T.
$$
Suppose that for each $m$ some $D_n$ misses $\overline{K_m\cap C}$.

Then every countable point-finite open cover $(W_i)_{i\in\mathbb N}$
admits sets $V_i\subseteq W_i$ covering $X$ with multiplicity at most
two, with $V_i\cap K_m$ relatively open in $K_m$ for all $i,m$.

## Proof

We first describe how to prepare the later members of a cover for a
single test set $K_m$. Put $D_n=X\setminus\bigcup_{i<n}W_i$. Choose
$k$ sufficiently large for the [binary shrinking lemma](order-two-binary-shrinking.md).
We can shrink the members from $k$ onwards to open sets covering $D_k$,
so that each is disjoint from all its successors together on some
neighbourhood of $K_m$. The neighbourhood may depend on the member.

Indeed, keep the uncovered part $B$ of $D_k$ inside an open remainder
$R$, initially $X$. At step $i\ge k$ the two sets
$$
R\cap W_i,\qquad R\cap\bigcup_{j>i}W_j
$$
cover $B$. The part missed by the second lies in $W_i$ and so misses
$D_{i+1}$. Shrink these two sets over $B$ to be disjoint near $K_m$.
Retain the first, remove it from $B$ and use the second as the new
remainder. No point can remain uncovered, since it would belong to
arbitrarily late members of the original cover.

Now keep a finite initial segment of length $k$ which, together with
the union of the later members as one set, covers $X$ with multiplicity
at most two. Require each later member to be disjoint from all its
successors together near $K_m$. Start with $k=m=0$.

Choose a longer initial segment, of length $k'$, and prepare the members
from $k'$ onwards for $K_{m+1}$ as above. The finite cover formed from
the first $k'$ members and the new remaining union has multiplicity at
most two near $K_m$. Indeed, among the members just brought into the
initial segment and the remaining union, at most one occurs there.
Only finitely many neighbourhoods have to be intersected.

Shrink the finite cover to multiplicity at most two everywhere. Restore
each member on that open neighbourhood by adding its former intersection
with the neighbourhood. Intersect the later members with the resulting
last set. This gives the required conditions for $K_{m+1}$ and preserves
each of the first $k'$ memberships on $K_m$.

For each index take the intersection of the successive sets. They
decrease and still cover by point-finiteness. Every triple of indices
eventually belongs to the initial segment, so the multiplicity is at
most two. Each index eventually has constant trace on each $K_m$,
giving relative openness. $\blacksquare$
