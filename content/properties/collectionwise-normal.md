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

[Normality](../theorems/collectionwise-normal-implies-normal.md) separates two disjoint closed sets, and hence finitely many. Collectionwise normality separates all members of a discrete family of closed sets at once. Every [paracompact](paracompact.md) Hausdorff space has this property, and it converts weaker conditions into stronger ones: a collectionwise normal [submetacompact](submetacompact.md) space is [paracompact](../theorems/submetacompact-collectionwise-normal-implies-paracompact.md). [Bing's Example G](../spaces/bing-example-g/index.md) is normal and Hausdorff but not collectionwise normal.
