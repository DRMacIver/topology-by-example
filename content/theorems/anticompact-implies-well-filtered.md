---
name: Every anticompact space is well-filtered
kind: implication
hypotheses: [anticompact]
conclusion: well-filtered
status: lean
lean: TopologyByExample.anticompact_wellFilteredSpace
---
## Statement

Every [anticompact](../properties/anticompact.md) topological space is [well-filtered](../properties/well-filtered.md).

## Proof

Let $\mathcal{K}$ be a nonempty filtered family of compact saturated subsets of an anticompact space $X$, and let $U$ be an open set with $\bigcap \mathcal{K} \subseteq U$. Fix $K_0 \in \mathcal{K}$. Since $X$ is anticompact, $K_0$ is finite. For each $x \in K_0 \setminus U$, we have $x \notin \bigcap \mathcal{K}$, so there exists $K_x \in \mathcal{K}$ with $x \notin K_x$. Because $K_0 \setminus U$ is finite and $\mathcal{K}$ is filtered, there exists $K \in \mathcal{K}$ contained in $K_0$ and in every $K_x$ for $x \in K_0 \setminus U$. Then $K \subseteq U$. $\blacksquare$
