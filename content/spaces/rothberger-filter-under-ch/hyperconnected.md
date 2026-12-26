---
value: true
status: lean
lean: TopologyByExample.GapFilter.preirreducible
lean_proof: TopologyByExample.GapFilter.preirreducible (TopologyByExample.GapFilter.exists_filter required_pos_ch).choose_spec.2.1
---
## Proof

By the gap condition for the identity function, some $A\in\mathcal F$
has infinite complement. For finite $s$ and $t$, every superset of
$A\cup s\cup t$ belongs to $[s]\cap[t]$. There are uncountably many
such supersets since the complement of $A\cup s\cup t$ is infinite.
Deleting a countable set from each basic neighbourhood therefore
leaves a common point. $\blacksquare$
