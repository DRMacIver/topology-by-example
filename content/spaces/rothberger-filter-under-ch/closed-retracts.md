---
value: false
status: lean
lean: TopologyByExample.GapFilter.not_closedRetracts
lean_proof: TopologyByExample.GapFilter.not_closedRetracts (TopologyByExample.GapFilter.exists_filter required_pos_ch).choose_spec.1 (TopologyByExample.GapFilter.exists_filter required_pos_ch).choose_spec.2.1
---
## Proof

The map $A\mapsto A\cup\{0\}$ retracts the space onto $[\{0\}]$.
The inverse image of $[t]$ is $[t\setminus\{0\}]$, and each fibre
has at most two points, so the inverse image of a countable set is
countable. This proves continuity. The retract is open and nonempty,
hence dense by [hyperconnectedness](hyperconnected.md). It misses
the cofinite set $\mathbb N\setminus\{0\}$ and so is not closed.
$\blacksquare$
