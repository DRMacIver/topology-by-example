---
name: Combining embeddings on disjoint open sets
kind: general
concerns: {properties: [embeddable-in-euclidean-space]}
status: lean
lean: TopologyByExample.EuclideanEmbeddable.disjoint_union
---
## Statement

Suppose $(G_i)_{i\in\mathbb N}$ is a pairwise disjoint family of
open sets and each $G_i$ embeds into the same $\mathbb R^n$.
Then $\bigcup_iG_i$ is
[embeddable in Euclidean space](../properties/embeddable-in-euclidean-space.md).

## Proof

Choose embeddings $f_i:G_i\to\mathbb R^n$. Send each $x\in G_i$
to $(i,f_i(x))$ in $\mathbb N\times\mathbb R^n$. This is an
embedding since the $G_i$ are disjoint and open, and the first
coordinate is discrete. Embed $\mathbb N$ into the real line to
finish. $\blacksquare$
