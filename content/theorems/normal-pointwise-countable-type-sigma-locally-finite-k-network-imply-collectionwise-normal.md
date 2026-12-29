---
name: Collectionwise normality from normality, pointwise countable type and a σ-locally finite $k$-network
kind: implication
hypotheses: [normal, pointwise-countable-type, sigma-locally-finite-k-network]
conclusion: collectionwise-normal
status: lean
lean: TopologyByExample.SigmaLocallyFiniteKNetwork.collectionwiseNormal_of_pointwiseCountableType
---
## Statement

Every [normal](../properties/normal.md) space of
[pointwise countable type](../properties/pointwise-countable-type.md) with a
[σ-locally finite $k$-network](../properties/sigma-locally-finite-k-network.md)
is [collectionwise normal](../properties/collectionwise-normal.md).

## Proof

Let $(F_i)_{i\in I}$ be a discrete family of closed sets. Normality
separates each $F_i$ from every disjoint closed set by disjoint open
neighbourhoods. Apply the
[expansion theorem for $k$-network levels](discrete-family-expansion-by-k-network-levels.md)
to obtain pairwise disjoint open sets $W_i$ with $F_i\subseteq W_i$
for every $i$. $\blacksquare$

In particular this applies to [first countable spaces](first-countable-implies-pointwise-countable-type.md)
with the same normality and network assumptions.
