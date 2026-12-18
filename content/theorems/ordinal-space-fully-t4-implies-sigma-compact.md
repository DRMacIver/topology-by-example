---
name: 'Fully $T_4$ ordinal spaces are σ-compact'
kind: implication
hypotheses: [ordinal-space, fully-t4]
conclusion: sigma-compact
status: lean
lean: TopologyByExample.OrdinalTopologySpace.sigmaCompact
cross_ids:
  pi-base: [T000821]
---
## Statement

Every [fully $T_4$](../properties/fully-t4.md) [ordinal space](../properties/ordinal-space.md) is [$\sigma$-compact](../properties/sigma-compact.md).

## Proof

If a countable set is unbounded above, the
[compact initial segments](ordinal-space-implies-weakly-locally-compact.md)
ending at its points cover the space. Otherwise every sequence lies in
a compact initial segment and has a cluster point, so the space is
countably compact. A [countably compact fully $T_4$ space is compact](countably-compact-fully-t4-implies-compact.md). $\blacksquare$
