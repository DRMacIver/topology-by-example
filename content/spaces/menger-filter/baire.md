---
value: false
status: lean
lean: TopologyByExample.GapFilter.not_baire
lean_proof: TopologyByExample.GapFilter.not_baire TopologyByExample.GapFilter.exists_menger_filter_zfc.choose_spec.1 TopologyByExample.GapFilter.exists_menger_filter_zfc.choose_spec.2.1
---
## Proof

For each $n$ the open set $[\{n\}]\setminus\{\mathbb N\}$ contains
$\mathbb N\setminus\{n+1\}$. It is therefore dense by
[hyperconnectedness](hyperconnected.md). The only set containing
every $n$ is precisely the one removed, so these countably many
dense open sets have empty intersection. $\blacksquare$
