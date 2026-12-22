---
name: Collectionwise Hausdorff
role: secondary
cross_ids:
  pi-base: P000246
lean: TopologyByExample.CollectionwiseHausdorffSpace X
lean_invariant: TopologyByExample.Homeomorph.collectionwiseHausdorff_iff
forms:
  adjective: collectionwise Hausdorff
  predicate: is collectionwise Hausdorff
  negation: is not collectionwise Hausdorff
  plural: are collectionwise Hausdorff
  plural_negation: are not collectionwise Hausdorff
---
## Definition

A space $X$ is **collectionwise Hausdorff** if for every closed discrete subset $D$ of $X$ there are pairwise disjoint open sets $U_x$, indexed by $x\in D$, with $x\in U_x$.

## Motivation

Collectionwise Hausdorffness strengthens the [Hausdorff](t2.md) axiom from separating pairs of points to simultaneously separating every closed discrete set of points. It is implied by [collectionwise normality](collectionwise-normal.md) in T₁ spaces and plays a central role in metrization theory and the study of [normal](normal.md) Moore spaces, where whether a space is collectionwise Hausdorff can depend on set-theoretic axioms.
