---
name: Closed finite-stage embeddings
status: lean
lean: TopologyByExample.MisraAllPairs.isClosedEmbedding_toLimit
---
## Statement

For every $n\in\mathbb N$, the canonical map from $X_n$ to the limit is a closed embedding.

## Proof

An open subset of $X_n$ extends through later stages by apex tails, while its earlier traces are preimages under the bonding maps. These sets have compatible traces and define an open subset of the limit with exactly the original trace on $X_n$. Singleton complements then separate the images of distinct points, proving injectivity and the induced topology.

The trace of the image of $X_n$ on an earlier stage is the whole stage. On a later stage it is exactly the image of the finite composite of bonding maps, which is closed. All these traces are closed, so the image of $X_n$ is closed in the quotient topology. $\blacksquare$
