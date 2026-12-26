---
value: true
status: lean
lean: TopologyByExample.GapFilter.nowhereLocallyCompact
lean_proof: TopologyByExample.GapFilter.nowhereLocallyCompact (TopologyByExample.GapFilter.exists_filter required_pos_ch).choose_spec.2.1
---
## Proof

Each nonempty open set is dense by [hyperconnectedness](hyperconnected.md).
Every compact set is [finite](anticompact.md) and therefore
[closed](t1.md). A compact neighbourhood would thus contain a dense
open set and equal the whole space, which is
[uncountable](countable.md). $\blacksquare$
