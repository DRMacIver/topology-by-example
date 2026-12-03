---
name: Nonmeagre hyperconnected countably metacompact spaces are countably compact
kind: implication
hypotheses: [second-category, hyperconnected, countably-metacompact]
conclusion: countably-compact
status: lean
lean: TopologyByExample.countablyCompactSpace_of_countablyMetacompact_of_nonmeagre
---
## Statement

Every [hyperconnected](../properties/hyperconnected.md), [countably metacompact](../properties/countably-metacompact.md) space of [second category](../properties/second-category.md) is [countably compact](../properties/countably-compact.md).

## Proof

Let $X$ be hyperconnected, countably metacompact and of second category. In a hyperconnected space, any two nonempty open sets intersect, so every nonempty open set is dense and its complement is closed with empty interior, hence nowhere dense.

Any point-finite family of nonempty open subsets of $X$ must be finite. Indeed, if it contained infinitely many distinct members, we could choose a sequence $(V_n)_{n \in \mathbb{N}}$ of pairwise distinct members. By point-finiteness, no point of $X$ belongs to $V_n$ for all $n$, so $X = \bigcup_{n \in \mathbb{N}} (X \setminus V_n)$ is a countable union of nowhere dense sets, contradicting that $X$ is of second category.

Now let $\mathcal{U}$ be a countable open cover of $X$. By countable metacompactness, $\mathcal{U}$ has a point-finite open refinement $\mathcal{V}$. Discarding $\emptyset$ (if present) from $\mathcal{V}$ leaves a point-finite family of nonempty open sets covering $X$, which must be finite by the previous paragraph. Picking one member of $\mathcal{U}$ containing each member of this finite cover yields a finite subcover of $\mathcal{U}$. $\blacksquare$
