---
property: weakly-lindelof
value: false
status: lean
lean: TopologyByExample.FiniteLevels.Point.not_weak
lean_proof: 'TopologyByExample.FiniteLevels.Point.not_weak h_positive h_several.le'
when: [positive, several]
---
The open sets $\{s:i\in s\}$, for $i\in D$, form a cover.
Given any countable selection, choose an $n$-element set
avoiding the selected coordinates. It is isolated and lies
outside their union. $\blacksquare$
