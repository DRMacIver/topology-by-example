---
name: Collectionwise Hausdorffness from pseudonormality, compact neighbourhoods and a σ-locally finite $k$-network
kind: implication
hypotheses: [pseudonormal, weakly-locally-compact, sigma-locally-finite-k-network]
conclusion: collectionwise-hausdorff
status: lean
lean: TopologyByExample.PseudonormalSpace.collectionwiseHausdorff
---
## Statement

Every [pseudonormal](../properties/pseudonormal.md),
[weakly locally compact](../properties/weakly-locally-compact.md)
space with a [σ-locally finite $k$-network](../properties/sigma-locally-finite-k-network.md)
is [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md).

## Proof

Let $D$ be closed and discrete. Each singleton in $D$ is closed in
$D$ and hence in the ambient space. These singletons form a discrete
family, since points outside $D$ have the open complement of $D$ as
a neighbourhood and each point of $D$ has an open neighbourhood
meeting $D$ only there.

Pseudonormality separates each singleton from every disjoint closed
set by disjoint open sets. The
[expansion theorem for $k$-network levels](discrete-family-expansion-by-k-network-levels.md)
therefore gives pairwise disjoint open neighbourhoods of the points
of $D$. $\blacksquare$
