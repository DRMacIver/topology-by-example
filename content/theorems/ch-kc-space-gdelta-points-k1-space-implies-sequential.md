---
name: 'Compactly coherent KC spaces with $G_\delta$ points are sequential under CH'
kind: implication
hypotheses: [kc-space, gdelta-points, k1-space]
conclusion: sequential
axioms: [ch]
status: lean
lean: TopologyByExample.CompactGDelta.sequential_of_ch_kc_gdelta_k1
---
## Statement

Assume the [continuum hypothesis](../axioms/ch.md). Every [$k_1$-space](../properties/k1-space.md) that is [KC](../properties/kc-space.md) and has [$G_\delta$ points](../properties/gdelta-points.md) is [sequential](../properties/sequential.md).

## Proof

Let $A \subseteq X$ be sequentially closed. Because $X$ is compactly coherent, it suffices to show that $A \cap K$ is closed in $K$ for every compact subset $K \subseteq X$.

Fix a compact subset $K \subseteq X$. Singletons remain $G_\delta$ in $K$, so under the continuum hypothesis $K$ is [sequentially compact](ch-compact-gdelta-points-implies-sequentially-compact.md). The subset $A \cap K$ is sequentially closed in $K$, hence sequentially compact and therefore countably compact. Every [countably compact subset of $K$ is compact](compact-gdelta-countably-compact-subsets.md), so $A \cap K$ is compact in $X$. Since $X$ is KC, $A \cap K$ is closed in $X$ and hence closed in $K$. $\blacksquare$
