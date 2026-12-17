---
property: sequentially-discrete
value: false
status: lean
when: [uncountable]
lean: TopologyByExample.ExceptionWedge.not_sequentiallyDiscrete
lean_proof: "by let := TopologyByExample.FanWedge.nontrivial; let := TopologyByExample.FanWedge.connectedFan; exact TopologyByExample.ExceptionWedge.not_sequentiallyDiscrete"
---
A nontrivial connected metric arm has no isolated points. Choose
a sequence converging to its base point and missing it throughout.
Its image in the wedge converges to $p$ without ever taking that
value. $\blacksquare$
