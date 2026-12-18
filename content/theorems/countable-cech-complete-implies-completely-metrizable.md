---
name: Countable Čech-complete spaces are completely metrizable
kind: implication
hypotheses: [countable, cech-complete]
conclusion: completely-metrizable
status: lean
lean: TopologyByExample.SmallPropertySets.completelyMetrizable_of_countable_cechComplete
---
## Statement

Every [countable](../properties/countable.md) [Čech-complete](../properties/cech-complete.md) space is [completely metrizable](../properties/completely-metrizable.md).

## Proof

Let $X$ be countable and Čech-complete, embedded densely as a $G_\delta$ subset $\bigcap_{n \in \mathbb{N}} U_n$ of a compact Hausdorff space $K$ with each $U_n$ open in $K$. For each $x \in X$ and $y \in X \setminus \{x\}$, choose disjoint open neighbourhoods $V_{x,y}$ of $x$ and $W_{x,y}$ of $y$ in $K$. For each $x \in X$ and $n \in \mathbb{N}$, regularity of $K$ yields an open set $G_{x,n}$ with $x \in G_{x,n} \subseteq \overline{G_{x,n}}^K \subseteq U_n$. Because $X$ is countable, the family of all $G_{x,n}$ and $V_{x,y}$ is countable, and finite intersections of its members generate a countable family of open subsets of $K$ that separates every $x \in X$ from every point of $K \setminus \{x\}$. By compactness of $K$, any neighbourhood of $x$ in $K$ contains a finite intersection of these sets, so their traces on $X$ form a countable base for $X$. Since $X$ is regular and second countable, it is metrizable; being a $G_\delta$ in a compact Hausdorff space, its image in any metric completion is also $G_\delta$, and hence $X$ is completely metrizable by Alexandrov's theorem. $\blacksquare$
