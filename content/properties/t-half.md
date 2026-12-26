---
name: '$T_{1/2}$'
aliases: ['T1/2']
role: secondary
counted: false
lean: (TopologyByExample.THalfSpace X)
lean_invariant: TopologyByExample.THalfSpace.invariant
forms:
  adjective: '$T_{1/2}$'
  predicate: 'is $T_{1/2}$'
  negation: 'is not $T_{1/2}$'
  plural: 'are $T_{1/2}$'
  plural_negation: 'are not $T_{1/2}$'
---
## Definition

A space is **$T_{1/2}$** if every singleton is open or closed, possibly both.

## Motivation

This axiom lies between [T₁](../theorems/t1-implies-t-half.md)
and [$T_D$](../theorems/t-half-implies-t-d.md).
The [Sierpiński space](../spaces/sierpinski-space/index.md) has one open
singleton and one closed singleton. Every
[submaximal space](../theorems/submaximal-implies-t-half.md) satisfies
$T_{1/2}$.
