---
name: Closed long lexicographic ray
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.LongLexicographicClosedRay.nontrivial}
lean:
  type: TopologyByExample.LongLexicographicClosedRay
  module: TopologyByExample.Spaces.ClosedLexRay
forms:
  subject: the closed long lexicographic ray
---
## Definition

Adjoin a greatest element $\infty$ to the
[long lexicographic ray](../long-lexicographic-ray/index.md)
and use the order topology. Neighbourhoods of the new point
contain all blocks beyond some countable ordinal.
