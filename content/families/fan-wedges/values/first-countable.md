---
property: first-countable
value: false
status: lean
when: [uncountable]
lean: TopologyByExample.ExceptionWedge.not_firstCountable
lean_proof: "by let := TopologyByExample.FanWedge.nontrivial; exact TopologyByExample.ExceptionWedge.not_firstCountable"
---
Any countable intersection of neighbourhoods of $p$ contains a whole
arm because the union of the exceptional sets is countable. A countable
neighbourhood base would have intersection $\{p\}$ by the
[T₁ property](t1.md). $\blacksquare$
