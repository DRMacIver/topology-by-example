---
property: countable-chain-condition
value: false
status: lean
when: [uncountable]
lean: TopologyByExample.ExceptionWedge.not_ccc
lean_proof: "by let := TopologyByExample.FanWedge.nontrivial; exact TopologyByExample.ExceptionWedge.not_ccc"
---
Removing $p$ from the arms gives an uncountable disjoint family
of nonempty open sets. $\blacksquare$
