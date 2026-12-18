---
name: Rational fan
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.RationalFan
  module: TopologyByExample.Spaces.RationalFan
forms:
  subject: the rational fan
---
## Definition

Replace each isolated point of the [sequential fan](../sequential-fan/index.md)
by a copy of the [rational line](../rationals/index.md). Each copy is open
with its usual topology. A neighbourhood base at the vertex consists of
the inverse images of neighbourhoods of the original vertex under the
projection that collapses each copy to the point it replaced.
