---
name: Discrete open expansions in collectionwise-normal spaces
kind: general
status: lean
lean: TopologyByExample.CollectionwiseNormalSpace.discrete_open_expansion
references:
  - {source: bing-1951-metrization, locator: "Theorem 10, p. 182"}
---
## Statement

Let $(F_i)_{i \in J}$ be a discrete family of closed sets in a [collectionwise-normal space](fully-t4-implies-collectionwise-normal.md) $X$, and let $(O_i)_{i \in J}$ be open sets with $F_i \subseteq O_i$ for each $i \in J$. Then there is a discrete family $(W_i)_{i \in J}$ of open sets in $X$ with $F_i \subseteq W_i \subseteq O_i$ for every $i \in J$.

## Proof

By collectionwise normality, choose a pairwise disjoint family $(U_i)_{i \in J}$ of open sets with $F_i \subseteq U_i$, and set $V_i = U_i \cap O_i$; then the sets $V_i$ are pairwise disjoint open sets with $F_i \subseteq V_i \subseteq O_i$. Because $(F_i)_{i \in J}$ is a discrete (hence locally finite) family of closed sets, its union $F = \bigcup_{i \in J} F_i$ is closed in $X$. Applying collectionwise normality to any pair of disjoint closed sets shows that $X$ is normal, so there is an open set $A \subseteq X$ with
$$F \subseteq A \subseteq \overline{A} \subseteq \bigcup_{i \in J} V_i.$$
Set $W_i = V_i \cap A$ for each $i \in J$. Then each $W_i$ is open and satisfies $F_i \subseteq V_i \cap A = W_i \subseteq O_i$.

To verify that $(W_i)_{i \in J}$ is discrete, let $x \in X$. If $x \in \overline{A}$, then $x \in V_i$ for some $i \in J$; since the sets $V_j$ are pairwise disjoint and $W_j \subseteq V_j$, the open neighbourhood $V_i$ of $x$ meets no $W_j$ with $j \ne i$. If $x \notin \overline{A}$, then $X \setminus \overline{A}$ is an open neighbourhood of $x$ disjoint from every $W_i$ (as $W_i \subseteq A \subseteq \overline{A}$). $\blacksquare$
