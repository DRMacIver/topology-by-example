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

The semi-Hausdorff axiom sits strictly between [T₁](t1.md) and [Hausdorff](t2.md): it strengthens T₁ by requiring the separating open set to be regular open, without demanding disjoint neighbourhoods of both points. Equivalently, a space is semi-Hausdorff precisely when its semiregularisation is T₁, making the property a natural companion to [semiregularity](semiregular.md). It is useful for testing where Hausdorffness is genuinely needed versus where separation by regular open sets suffices.
