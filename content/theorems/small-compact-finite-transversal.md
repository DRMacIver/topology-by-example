---
name: Closed sets meeting a small compact set infinitely often
kind: general
concerns:
  properties: [compact, cardinality-less-than-c]
status: lean
lean: TopologyByExample.compact_finite_transversal
---
## Statement

Let $K$ be a compact subset of a space $X$ with
[$|K|<\mathfrak{c}$](../properties/cardinality-less-than-c.md), and let
$(F_i)_{i\in I}$ be a family of closed subsets of $X$. If for every sequence
$(i_n)$ in $I$ some point of $K$ belongs to $F_{i_n}$ for infinitely many
$n$, then some finite subset of $K$ meets every $F_i$.

## Proof

Intersect each $F_i$ with $K$ and work in the subspace $K$. We assign
[ordinal](../glossary/ordinal-and-cofinality.md) ranks to its closed
subsets. The key is that a closed set without a rank would contain two
disjoint closed sets without ranks.

*Assigning ranks.* At stage $\alpha$ give rank $\alpha$ to each as yet
unranked closed set $H$ for which there is a finite set $B_H\subseteq H$
such that every nonempty closed subset of $H$ missing $B_H$ has already
received a rank. Keep one such $B_H$. In particular the empty set has
rank zero.

Suppose $H$ never receives a rank. Then for every finite $B\subseteq K$
there is a nonempty closed subset of $H$ missing $B$ that never receives
a rank. Otherwise the ranks of all such subsets would be bounded by a
single ordinal, since the closed subsets form a set. At a later stage
$B\cap H$ would qualify $H$ for a rank.

*Splitting.* Call a closed set *unranked* if it never receives a rank.
Suppose $H$ is unranked. The unranked closed subsets of $H$ have empty
intersection, since they can avoid any one point. Compactness gives
finitely many with empty intersection. Taking the first ranked
intersection in the successive intersections of this list gives two
unranked closed subsets $A,C$ of $H$ with ranked intersection.

Among such pairs choose one minimising the rank of $A\cap C$. If the
intersection is nonempty, choose an unranked closed subset $A'$ of $A$
missing $B_{A\cap C}$. If $A'\cap C$ were nonempty, it would have smaller
rank than $A\cap C$, contradicting the choice of $A,C$. So $A'$ and $C$ are
disjoint. Thus in all cases $H$ has two disjoint unranked closed subsets.

Starting with $H$ and splitting at each finite binary word gives a binary
tree of nonempty closed sets, with disjoint children contained in their
parent. Along each infinite branch compactness gives a common point.
Different branches give different points. This contradicts
$|K|<2^{\aleph_0}$, so every closed subset of $K$ has a rank.

*Finding the finite set.* Suppose no finite subset of $K$ meets every
$F_i$. Choose $i_n$ recursively so that $F_{i_n}$ misses $B_H$ for
every intersection $H$ of a subfamily of $F_{i_0},\ldots,F_{i_{n-1}}$,
including $K$ for the empty subfamily. This excludes only finitely many
points. By hypothesis there are $n_0<n_1<\cdots$ for which the sets
$F_{i_{n_j}}$ have a common point. Their successive intersections are
nonempty and have strictly decreasing ranks, which is impossible.
$\blacksquare$
