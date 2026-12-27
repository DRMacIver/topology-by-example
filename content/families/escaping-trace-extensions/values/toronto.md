---
property: toronto
when: [countably-paracompact, noncompact]
value: false
status: lean
lean: TopologyByExample.EscapingTraces.Data.not_toronto
lean_proof: 'TopologyByExample.EscapingTraces.Data.not_toronto M h_noncompact'
---
The space $Y$ [fails countable paracompactness](countably-paracompact.md).
It is the union of three countably paracompact subspaces,
namely $X$, the integers and the set of all $z_i$. The last two
are discrete by the singletons and the tails. Since $Y$ is
infinite, at least one piece has cardinality $|Y|$, and none
is homeomorphic to $Y$. $\blacksquare$
