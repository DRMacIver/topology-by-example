---
name: 'A generic point and a point-finite base force a finite topology'
kind: implication
hypotheses: [has-generic-point, point-finite-base]
conclusion: finitely-many-open-sets
status: lean
lean: TopologyByExample.HasPointFiniteBase.finite_opens
---
## Statement

A space with a [generic point](../properties/has-generic-point.md) and
a [point-finite base](../properties/point-finite-base.md) has
[only finitely many open sets](../properties/finitely-many-open-sets.md).

## Proof

Every nonempty basic open set contains the generic point. There are
only finitely many such sets and every open set is a union of them. $\blacksquare$
