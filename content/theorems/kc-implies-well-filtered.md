---
name: KC spaces are well-filtered
kind: implication
hypotheses: [kc-space]
conclusion: well-filtered
status: lean
lean: TopologyByExample.wellFilteredSpace_of_kcSpace
---
## Statement

Every [KC](../properties/kc-space.md) space is [well-filtered](../properties/well-filtered.md).

## Proof

Let $X$ be a KC space, let $\mathcal{K}$ be a nonempty filtered family of compact saturated subsets of $X$, and let $U \subseteq X$ be open with $\bigcap \mathcal{K} \subseteq U$. Suppose for contradiction that no $K \in \mathcal{K}$ satisfies $K \subseteq U$. Fix $K_0 \in \mathcal{K}$. Because $X$ is KC, each $K \in \mathcal{K}$ is closed, so each $K \setminus U$ is closed. Any finite subfamily $K_1, \dots, K_n \in \mathcal{K}$ has a lower bound $M \in \mathcal{K}$ with $M \subseteq K_0 \cap K_1 \cap \dots \cap K_n$, and $M \setminus U$ is nonempty, so the family $\{K \setminus U : K \in \mathcal{K}\}$ has the finite intersection property inside the compact set $K_0$. Hence there exists $x \in K_0 \cap \bigcap_{K \in \mathcal{K}} (K \setminus U) = (\bigcap \mathcal{K}) \setminus U$, contradicting $\bigcap \mathcal{K} \subseteq U$. $\blacksquare$
