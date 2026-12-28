---
name: 'Has a point-finite base'
role: secondary
counted: false
lean: (TopologyByExample.HasPointFiniteBase X)
lean_invariant: TopologyByExample.HasPointFiniteBase.invariant
forms:
  noun: 'point-finite base'
  predicate: 'has a point-finite base'
  negation: 'has no point-finite base'
  plural: 'have a point-finite base'
  plural_negation: 'have no point-finite base'
---
## Definition

A space $X$ has a **point-finite base** if it has a base
$\mathcal B$ such that each $x\in X$ lies in only finitely many
members of $\mathcal B$.

## Motivation

Intersecting the finitely many basic neighbourhoods of a point
gives a least open neighbourhood. Thus every space with such a base
is [Alexandrov](../theorems/point-finite-base-implies-alexandrov.md).
For a $T_0$ Alexandrov space the least open neighbourhoods form a
point-finite base exactly when
[singleton closures are finite](../theorems/point-finite-base-finite-closures.md).
Here finiteness limits how often a point occurs in the base, with
no limit on the size of an individual basic open set.
