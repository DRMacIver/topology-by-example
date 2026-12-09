---
name: Sober spaces are well-filtered
kind: implication
hypotheses: [sober]
conclusion: well-filtered
status: lean
lean: TopologyByExample.wellFilteredSpace_of_soberSpace
---
## Statement

Every [sober](../properties/sober.md) space is [well-filtered](../properties/well-filtered.md).

## Proof

Let $X$ be a sober space, let $\mathcal{K}$ be a nonempty filtered family of compact saturated subsets of $X$, and let $U \subseteq X$ be open with $\bigcap \mathcal{K} \subseteq U$. Suppose for contradiction that no $K \in \mathcal{K}$ satisfies $K \subseteq U$, so $K \cap (X \setminus U)$ is nonempty for every $K \in \mathcal{K}$. Consider the collection $\mathcal{P}$ of closed subsets $A \subseteq X \setminus U$ meeting every $K \in \mathcal{K}$, ordered by reverse inclusion. For any chain $\mathcal{C} \subseteq \mathcal{P}$ and any $K \in \mathcal{K}$, the finite intersection property holds for $\{K \cap A : A \in \mathcal{C}\}$ inside the compact set $K$, so $\bigcap \mathcal{C} \in \mathcal{P}$. By Zorn's lemma, $\mathcal{P}$ has a minimal element $A$. The set $A$ is nonempty and irreducible: if $A \subseteq Z_1 \cup Z_2$ with $Z_1, Z_2$ closed and neither containing $A$, minimality yields $K_1, K_2 \in \mathcal{K}$ disjoint from $A \cap Z_1$ and $A \cap Z_2$ respectively, and a lower bound $K_3 \in \mathcal{K}$ of $K_1, K_2$ would be disjoint from $A$. By sobriety, $A = \overline{\{x\}}$ for some $x \in A \subseteq X \setminus U$. For each $K \in \mathcal{K}$, picking $y \in K \cap A$ gives $y \le_\tau x$, hence $x \in K$ because $K$ is saturated. Thus $x \in \bigcap \mathcal{K} \subseteq U$, a contradiction. $\blacksquare$
