---
name: Collectionwise normal
role: secondary
cross_ids:
  pi-base: P000088
lean: TopologyByExample.CollectionwiseNormalSpace X
lean_invariant: TopologyByExample.Homeomorph.collectionwiseNormal_iff
forms:
  adjective: collectionwise normal
  predicate: is collectionwise normal
  negation: is not collectionwise normal
  plural: are collectionwise normal
  plural_negation: are not collectionwise normal
---
## Definition

A family $(F_i)_{i\in I}$ of subsets of $X$ is **discrete** if every point of $X$ has an open neighbourhood meeting at most one member of the family.

A space $X$ is **collectionwise normal** if for every discrete family $(F_i)_{i\in I}$ of closed sets there are pairwise disjoint open sets $U_i$ with $F_i\subseteq U_i$ for every $i$.

## Motivation

Collectionwise normality strengthens [normality](normal.md) from pairs of disjoint closed sets to arbitrary discrete families of closed sets, and sits between [paracompactness](paracompact.md) and normality in Hausdorff spaces. It is a key ingredient in Bing's metrization criterion for [metrizable](metrizable.md) spaces, and [Bing's example G](../spaces/bing-example-g/index.md) shows that a normal Hausdorff space need not be collectionwise normal.
