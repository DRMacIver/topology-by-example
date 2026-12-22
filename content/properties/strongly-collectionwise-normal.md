---
name: Strongly collectionwise normal
role: secondary
cross_ids:
  pi-base: P000207
lean: TopologyByExample.StronglyCollectionwiseNormalSpace X
lean_invariant: TopologyByExample.Homeomorph.stronglyCollectionwise_iff
forms:
  adjective: strongly collectionwise normal
  predicate: is strongly collectionwise normal
  negation: is not strongly collectionwise normal
  plural: are strongly collectionwise normal
  plural_negation: are not strongly collectionwise normal
---
## Definition

A space $X$ is **strongly collectionwise normal** if for each neighbourhood $R$ of the diagonal in $X\times X$ there is another neighbourhood $S$ of the diagonal with $S\circ S\subseteq R$. In other words, whenever $(x,y)$ and $(y,z)$ lie in $S$, the pair $(x,z)$ lies in $R$.

A relation is a neighbourhood of the diagonal precisely when for each $x$ it contains $U\times U$ for some open neighbourhood $U$ of $x$. Indeed, intersect the two sides of a basic open rectangle around $(x,x)$.

## Motivation

Strong collectionwise normality is the uniform-space condition that all neighbourhoods of the diagonal form a uniformity compatible with the topology, making the fine uniformity as large as possible. Every [paracompact](paracompact.md) [Hausdorff](t2.md) space is strongly collectionwise normal, and every strongly collectionwise normal space is [collectionwise normal](collectionwise-normal.md) and therefore [normal](normal.md). The property separates paracompactness from collectionwise normality in the hierarchy of covering and separation axioms.
