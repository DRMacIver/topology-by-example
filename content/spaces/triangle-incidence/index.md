---
name: Triangle incidence space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.FiniteIncidence.Triangle
  module: TopologyByExample.Spaces.FiniteIncidenceIntersections
forms:
  subject: the triangle incidence space
---
## Definition

Take three vertices $v_0,v_1,v_2$. For each singleton or two-element set
$F\subseteq\{0,1,2\}$ add a point $p_F$ below the vertices $v_i$ for
$i\in F$. These are all the strict comparisons. Give the order the
[Alexandrov topology](../../properties/alexandrov.md) of upper sets.

## Description

This [finite](finite.md), [submaximal](submaximal.md) space is
[anti-Urysohn](anti-urysohn.md). Any two nonempty open sets have
intersecting closures. The three open vertex singletons have no
common point in their closures, so
[superconnectedness fails](superconnected.md).
