---
name: 'Lindelöf developable spaces have countable bases'
kind: implication
hypotheses: [lindelof, developable]
conclusion: second-countable
status: lean
lean: TopologyByExample.Develop.second_countable
cross_ids:
  pi-base: [T000714]
---
## Statement

Every Lindelöf developable space is second countable.

## Proof

Take a countable subcover at each level of a development. The union of
these families is countable. Given a point and an open neighbourhood,
there is a level at which every cover member containing the point lies
inside the neighbourhood. The chosen subcover at that level contains
such a member, proving the basis property.
$\blacksquare$
