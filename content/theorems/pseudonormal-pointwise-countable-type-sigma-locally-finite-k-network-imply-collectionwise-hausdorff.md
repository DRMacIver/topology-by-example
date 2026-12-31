---
name: Collectionwise Hausdorffness from pseudonormality, pointwise countable type and a σ-locally finite $k$-network
kind: implication
hypotheses: [pseudonormal, pointwise-countable-type, sigma-locally-finite-k-network]
conclusion: collectionwise-hausdorff
status: lean
lean: TopologyByExample.PseudonormalSpace.collectionwiseHausdorff_of_pointwiseCountableType
---
## Statement

Every [pseudonormal](../properties/pseudonormal.md) space of
[pointwise countable type](../properties/pointwise-countable-type.md) with a
[σ-locally finite $k$-network](../properties/sigma-locally-finite-k-network.md)
is [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md).

## Proof

Let $D$ be a closed discrete subspace. Its singletons form a
discrete family in the whole space. Each point of $D$ has an open
neighbourhood meeting $D$ only there, and the open complement of $D$
serves for points outside $D$.

Each singleton in $D$ is closed in $D$ and hence in the whole space.
Pseudonormality separates it from every disjoint closed set by
disjoint open neighbourhoods. The
[expansion theorem for $k$-network levels](discrete-family-expansion-by-k-network-levels.md)
therefore gives pairwise disjoint open neighbourhoods of the points
of $D$. $\blacksquare$

In particular this applies to [first countable spaces](first-countable-implies-pointwise-countable-type.md)
with the same pseudonormality and network assumptions.
