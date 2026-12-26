---
property: countable
value: false
when: [uncountable]
status: lean
lean: TopologyByExample.InfiniteChain.countable_iff
lean_proof: 'fun h ↦ h_uncountable.not_countable ((TopologyByExample.InfiniteChain.countable_iff o).mp h)'
---
The copy of $Z$ is already uncountable. $\blacksquare$
