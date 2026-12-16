---
name: Space of nonzero sign triples
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.SignTriples.sheet_nonempty}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.SignTriples.sheet_nontrivial}
lean:
  type: TopologyByExample.SignTriples.Sheet
  module: TopologyByExample.Theorems.AlgebraicTopology.Bundle04
forms:
  subject: the space of nonzero sign triples
---
## Definition

Take the triples in $\{0,+,-\}^3$ other than $(0,0,0)$.
Put $v\le w$ if $w$ can be obtained from $v$ by replacing some
zero entries with signs, leaving all nonzero entries unchanged.
An open set is an upper set for this order. The upper sets include
the empty set and the whole space and are closed under arbitrary unions
and intersections.

## Description

This [finite](finite.md), [$T_0$](t0.md) space is
[simply connected](simply-connected.md).
Simultaneously reversing all signs gives a
[double covering](../antipodal-sign-triples/results/double-covering.md)
of the [antipodal quotient](../antipodal-sign-triples/index.md).
