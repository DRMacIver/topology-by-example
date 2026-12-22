---
value: true
status: lean
lean: TopologyByExample.PairedPlane.nowhereLocallyCompact
---
Let $K$ be a set with nonempty interior $U$. If $U$ contains a point of the plane then
its trace on the plane contains some $p_s$ with $s\in\mathbb Q^2$, so $U$ meets the block $K_s$. Hence
$U$ meets some block $K_s$ in any case. Choose a point $x$ in the intersection.

In the [definition of the block](../few-maps-limits/index.md) each point $y$ has infinitely many
children, indexed by letters, and distinct points have no common child. An open set containing $x$
contains the children of $x$ for a set of letters belonging to a free ultrafilter $F$ determined by $x$.
So the set $A$ of letters whose child of $x$ lies in $U$ is infinite. Split $A$ into two
infinite sets. They are disjoint, so one of them, $B$, does not belong to $F$. Let $D\subseteq U$ be
the set of children of $x$ with letters in $B$.

Every subset $T$ of $D$ is closed. For this we check that the complement of $T$ is open. It contains the plane
and all blocks other than $K_s$. In $K_s$ it contains the children of $x$ for all letters outside $B$, which form a member
of $F$, and all children of every other point. In particular it meets $K_s$.

Thus $D$ is an infinite subset of $K$ all of whose subsets are closed in the space, and it has no
accumulation point. An infinite subset of a compact set has one, so $K$ is not compact. $\blacksquare$
