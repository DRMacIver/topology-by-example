---
name: Collectionwise Hausdorff
role: main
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

In a [Hausdorff](t2.md) space any two points have disjoint neighbourhoods. A collectionwise Hausdorff space separates all points of a closed discrete set at once, and a [T₁](t1.md) space with this property is [Hausdorff](../theorems/collectionwise-hausdorff-t1-implies-t2.md). Every [collectionwise normal](../theorems/collectionwise-normal-implies-collectionwise-hausdorff.md) space has the property, but the converse fails for the [deleted Tychonoff plank](../spaces/deleted-tychonoff-plank/index.md). The [Niemytzki plane](../spaces/niemytzki-plane/index.md) is Hausdorff but not collectionwise Hausdorff. The [Ψ-space of a Luzin family](../spaces/luzin-traces/index.md) is [pseudonormal](../spaces/luzin-traces/pseudonormal.md) but [not collectionwise Hausdorff](../spaces/luzin-traces/collectionwise-hausdorff.md).
