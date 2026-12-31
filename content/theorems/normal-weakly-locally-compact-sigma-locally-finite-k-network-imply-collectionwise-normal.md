---
name: Collectionwise normality from normality, compact neighbourhoods and a σ-locally finite $k$-network
kind: implication
hypotheses: [normal, weakly-locally-compact, sigma-locally-finite-k-network]
conclusion: collectionwise-normal
status: lean
lean: TopologyByExample.SigmaLocallyFiniteKNetwork.collectionwiseNormal
---
## Statement

Every [normal](../properties/normal.md),
[weakly locally compact](../properties/weakly-locally-compact.md)
space with a [σ-locally finite $k$-network](../properties/sigma-locally-finite-k-network.md)
is [collectionwise normal](../properties/collectionwise-normal.md).

## Proof

Let $(F_i)_{i\in I}$ be a discrete family of closed sets. Normality
separates each $F_i$ from any disjoint closed set by disjoint open
sets. The
[expansion theorem for $k$-network levels](discrete-family-expansion-by-k-network-levels.md)
gives pairwise disjoint open sets $W_i$ with $F_i\subseteq W_i$
for every $i$. $\blacksquare$
