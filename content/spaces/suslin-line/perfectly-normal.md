---
value: true
status: lean
lean: instance
---
## Proof

Since $S$ is [linearly orderable](linearly-orderable.md), it is completely normal (and in particular normal) because [linearly orderable spaces are completely normal](../../theorems/linearly-orderable-implies-completely-normal.md). It remains to show that every open subset $U \subseteq S$ is an $F_\sigma$ set (so that every closed set is a $G_\delta$ set).

Because $S$ is [locally connected](results/locally-connected.md), every connected component $C$ of $U$ is open in $S$. The connected components of $U$ are pairwise disjoint nonempty open sets, so by the [countable chain condition](results/countable-chain-condition.md) there are only countably many of them. It therefore suffices to show that each nonempty open connected subset $C \subseteq S$ is a countable union of closed subsets of $S$.

A connected subset $C$ of a linearly ordered space is order-convex: if $x < y < z$ with $x, z \in C$ and $y \notin C$, then $\{t \in C : t < y\}$ and $\{t \in C : t > y\}$ would separate $C$. By Zorn's lemma, choose a maximal pairwise disjoint family $\mathcal{I}$ of nonempty open intervals $(l, r) \subseteq C$. By the countable chain condition, $\mathcal{I}$ is countable. Its set of right endpoints $R = \{r : (l, r) \in \mathcal{I}\}$ is cofinal in $C$: if some $x \in C$ satisfied $x > r$ for all $(l, r) \in \mathcal{I}$, then openness of $C$ and density of $S$ without endpoints would yield $u, v \in C$ with $x < u < v$, so $(u, v) \subseteq C$ could be adjoined to $\mathcal{I}$, contradicting maximality. By the dual argument reversing the order, the set of left endpoints $L' = \{l : (l, r) \in \mathcal{I}\}$ is coinitial in $C$.

Since $C$ is order-convex, every closed interval $[l, r]$ with $l \in L'$, $r \in R$ and $l \le r$ lies in $C$, and every $x \in C$ lies in some such $[l, r]$. Hence $C$ is a countable union of closed intervals $[l, r]$, each of which is closed in $S$. Taking the union over the countably many components of $U$ expresses $U$ as an $F_\sigma$ set. $\blacksquare$
