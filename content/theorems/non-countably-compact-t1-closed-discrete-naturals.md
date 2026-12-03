---
name: Closed discrete naturals in a non-countably-compact T₁ space
kind: general
status: lean
lean: TopologyByExample.exists_isClosedEmbedding_nat_of_not_countablyCompact
concerns:
  properties: [countably-compact, t1]
---
## Statement

Every [T₁](../properties/t1.md) space that is not [countably compact](../properties/countably-compact.md) contains a closed subspace homeomorphic to the discrete space $\mathbb{N}$.

## Proof

Since $X$ is T₁ and not countably compact, it is not [limit point compact](t1-limit-point-compact-implies-countably-compact.md), so there is an infinite subset $S \subseteq X$ with no accumulation point in $X$. Every subset $A \subseteq S$ also has no accumulation point in $X$, and is therefore closed in $X$.

Choose an injection $f : \mathbb{N} \to S$. Equipping $\mathbb{N}$ with the discrete topology, $f$ is continuous and injective. For every subset $B \subseteq \mathbb{N}$, its image $f(B)$ is a subset of $S$ and hence closed in $X$. Thus $f$ is a continuous closed injection, and therefore a closed embedding of discrete $\mathbb{N}$ into $X$. $\blacksquare$
