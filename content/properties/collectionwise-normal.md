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
