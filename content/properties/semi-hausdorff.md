---
name: Semi-Hausdorff
aliases: []
role: secondary
cross_ids:
  pi-base: P000169
lean: TopologyByExample.SemiHausdorffSpace X
lean_invariant: TopologyByExample.SemiHausdorffSpace.invariant
forms:
  adjective: semi-Hausdorff
  predicate: is semi-Hausdorff
  negation: is not semi-Hausdorff
  plural: are semi-Hausdorff
  plural_negation: are not semi-Hausdorff
---
## Definition

A space is **semi-Hausdorff** if for every ordered pair of distinct points $x,y$ there is a regular open set containing $x$ and omitting $y$. A set $U$ is *regular open* if $U=\operatorname{int}\overline{U}$.

## Motivation

The semi-Hausdorff axiom separates each point from each other point by a regular open set. It lies between the [Hausdorff](../theorems/t2-implies-semi-hausdorff.md) and [T₁](../theorems/semi-hausdorff-implies-t1.md) axioms. The [cofinite topology on the natural numbers](../spaces/cofinite-naturals/index.md) is T₁ but not semi-Hausdorff. For spaces that have a base of regular open sets, the [semiregular](semiregular.md) ones, it is equivalent to [T₁](../theorems/t1-semiregular-implies-semi-hausdorff.md). For [extremally disconnected](../theorems/extremally-disconnected-semi-hausdorff-implies-t2.md) spaces it is equivalent to the Hausdorff axiom.
