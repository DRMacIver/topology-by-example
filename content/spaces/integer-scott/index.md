---
name: Scott topology on the integers with a greatest point
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.IntegerScott
  module: TopologyByExample.Spaces.IntegerScott
forms:
  subject: the integers with a greatest point in the Scott topology
---
## Definition

Adjoin a point $\infty$ above every integer in the usual order on
$\mathbb Z$. Besides the empty set and the whole space, take as
open sets all tails $(n,\infty]$ for $n\in\mathbb Z$. They are
nested. A nonempty union of tails is the tail with the least
threshold if there is one, and the whole space otherwise.
Finite nonempty intersections take the greatest threshold.

## Description

The space is [sober](sober.md) and has
[finitely many homeomorphism orbits](finitely-many-orbits.md).
Every finite open cover [contains the whole space](finite-dimensional.md),
but the countable cover by tails has
[no point-finite open refinement](countably-metacompact.md).
