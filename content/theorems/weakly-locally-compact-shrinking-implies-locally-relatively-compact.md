---
name: Weakly locally compact shrinking spaces are locally relatively compact
kind: implication
hypotheses: [weakly-locally-compact, shrinking]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.locallyRelativelyCompactSpace_of_weaklyLocallyCompactSpace_of_shrinkingSpace
---
## Statement

Every [weakly locally compact](../properties/weakly-locally-compact.md), [shrinking](../properties/shrinking.md) space is [locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

Let $X$ be a weakly locally compact, shrinking space and let $x \in X$. For each $y \in \overline{\{x\}}$, weak local compactness gives a compact set $K_y \subseteq X$ and an open set $U_y \subseteq X$ with $y \in U_y \subseteq K_y$.

The family $\{ X \setminus \overline{\{x\}} \} \cup \{ U_y : y \in \overline{\{x\}} \}$ is an open cover of $X$. By the shrinking property, there exist open sets $W_0$ and $W_y$ ($y \in \overline{\{x\}}$) covering $X$ such that $\overline{W_0} \subseteq X \setminus \overline{\{x\}}$ and $\overline{W_y} \subseteq U_y$ for every $y \in \overline{\{x\}}$. Since $x \in \overline{\{x\}}$, we have $x \notin W_0$, so $x \in W_y$ for some $y \in \overline{\{x\}}$. Because $\overline{W_y}$ is a closed subset of the compact set $K_y$, it is compact, giving an open neighbourhood of $x$ with compact closure. $\blacksquare$
