---
property: compact-open-homeo-group
value: false
status: lean
lean: TopologyByExample.BranchBox.not_compact_open
lean_proof: 'TopologyByExample.BranchBox.not_compact_open A h_nonempty'
when: [nonempty]
---
Choose a tested branch. Requiring its word at every position $n$
with level $n$ gives a [clopen copy of Baire space](../results/baire.md).
Continuity of inversion would pass to this clopen subspace by
extending homeomorphisms by the identity. This contradicts
[the failure of continuity there](../../../spaces/baire-space/compact-open-homeo-group.md). $\blacksquare$
