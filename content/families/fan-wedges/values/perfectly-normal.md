---
property: perfectly-normal
value: false
status: lean
when: [uncountable]
lean: TopologyByExample.ExceptionWedge.not_perfectlyNormal
lean_proof: "by let := TopologyByExample.FanWedge.nontrivial; exact TopologyByExample.ExceptionWedge.not_perfectlyNormal"
---
The [closed singleton](t1.md) $\{p\}$ cannot be a $G_\delta$,
since [every countable intersection of its neighbourhoods contains an arm](first-countable.md). $\blacksquare$
