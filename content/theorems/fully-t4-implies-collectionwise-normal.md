---
name: Full T₄ implies collectionwise normality
kind: general
status: lean
lean: TopologyByExample.FullyT4Space.disjoint_open_expansion
references:
  - {source: bing-1951-metrization, locator: "Theorem 12, pp. 183–184"}
---
## Statement

A family $(F_j)_{j \in J}$ of subsets of a space $X$ is *discrete* if every
point of $X$ has an open neighbourhood meeting at most one $F_j$. In a
[fully T₄](../properties/fully-t4.md) space, every discrete family
$(F_j)_{j \in J}$ (over an arbitrary index set $J$) has pairwise disjoint open
supersets $U_j \supseteq F_j$. In particular, every fully T₄ space is
*collectionwise normal* (every discrete family of closed sets has pairwise
disjoint open supersets).

## Proof

For each $x \in X$, choose an open neighbourhood $O_x$ meeting at most one
$F_j$. By the [point-star form of full T₄](../properties/fully-t4.md), the open
cover $\{O_x : x \in X\}$ admits an open cover $\mathcal{V}$ such that for
every point $p \in X$, the union of all members of $\mathcal{V}$ containing $p$
lies in some $O_x$. For each $j \in J$, set
$$
U_j = \bigcup \{V \in \mathcal{V} : V \cap F_j \ne \emptyset\}.
$$
Each $U_j$ is open, and since $\mathcal{V}$ covers $X$, every point of $F_j$
lies in some $V \in \mathcal{V}$ meeting $F_j$, so $F_j \subseteq U_j$. If a
point $p$ belonged to $U_i \cap U_j$, then some $V_1, V_2 \in \mathcal{V}$
containing $p$ would meet $F_i$ and $F_j$ respectively; since
$V_1 \cup V_2 \subseteq O_x$ for some $x \in X$, the set $O_x$ would meet both
$F_i$ and $F_j$, forcing $i = j$. Thus the sets $U_j$ are pairwise disjoint.
$\blacksquare$

The converse fails: [Rudin's space](../spaces/rudin-dowker-space/index.md)
is [collectionwise normal](../spaces/rudin-dowker-space/results/collectionwise-normality.md)
but [not fully T₄](collectionwise-normal-not-fully-t4.md).
