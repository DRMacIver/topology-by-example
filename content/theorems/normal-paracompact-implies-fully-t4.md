---
name: Normal paracompact spaces are fully T₄
kind: implication
hypotheses: [normal, paracompact]
conclusion: fully-t4
status: lean
lean: TopologyByExample.fullyT4Space_of_normalSpace_of_paracompactSpace
---
## Statement

Every [normal](../properties/normal.md), [paracompact](../properties/paracompact.md) space is [fully T₄](../properties/fully-t4.md).

## Proof

Let $X$ be a normal paracompact space and let $\mathcal{U}$ be an open cover of $X$. By paracompactness, $\mathcal{U}$ has a locally finite open refinement $\{W_i : i \in J\}$. Because a locally finite open cover is point-finite and $X$ is normal, the shrinking lemma supplies closed subsets $F_i \subseteq W_i$ ($i \in J$) that still cover $X$; the family $\{F_i : i \in J\}$ remains locally finite.

For each $y \in X$, define
$$V_y = \Bigl(\bigcap \{W_i : i \in J,\ y \in F_i\}\Bigr) \setminus \bigcup \{F_i : i \in J,\ y \notin F_i\}.$$
Because $\{F_i : i \in J\}$ is locally finite, the index set $\{i \in J : y \in F_i\}$ is finite (making the intersection open) and the union $\bigcup \{F_i : y \notin F_i\}$ is a locally finite union of closed sets (hence closed). Thus $V_y$ is an open neighbourhood of $y$, and $\{V_y : y \in X\}$ is an open cover of $X$.

Given any $x \in X$, choose $i \in J$ with $x \in F_i$, and pick $U \in \mathcal{U}$ with $W_i \subseteq U$. If $x \in V_y$ for some $y \in X$, then $x \notin \bigcup \{F_j : y \notin F_j\}$, so $y \in F_i$, which by definition of $V_y$ gives $V_y \subseteq W_i \subseteq U$. Hence the union of all $V_y$ containing $x$ lies in $U$, so $\{V_y : y \in X\}$ is an open point-star refinement of $\mathcal{U}$. $\blacksquare$
