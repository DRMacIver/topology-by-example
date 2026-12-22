---
name: 'Compactly coherent KC spaces with $G_\delta$ points are strongly KC'
kind: implication
hypotheses: [k1-space, gdelta-points, kc-space]
conclusion: strongly-kc
status: lean
lean: TopologyByExample.StronglyKCCriteria.stronglyKC_of_k1_gdelta_kc
---
## Statement

Every [$k_1$-space](../properties/k1-space.md) that is [KC](../properties/kc-space.md) and has [$G_\delta$ points](../properties/gdelta-points.md) is [strongly KC](../properties/strongly-kc.md).

## Proof

Let $A \subseteq X$ be countably compact. Because $X$ is compactly coherent, $A$ is closed in $X$ provided $A \cap K$ is closed in $K$ for every compact subset $K \subseteq X$.

Fix a compact subset $K \subseteq X$. Since $X$ is KC, $K$ is closed in $X$, so $A \cap K$ is a closed subset of the countably compact subspace $A$ and is therefore countably compact. Singletons remain $G_\delta$ in $K$, so every [countably compact subset of $K$ is compact](compact-gdelta-countably-compact-subsets.md). Thus $A \cap K$ is compact in $X$, hence closed in $X$ by the KC property, and therefore closed in $K$. $\blacksquare$
