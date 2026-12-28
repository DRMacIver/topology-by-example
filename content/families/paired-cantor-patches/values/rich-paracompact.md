---
property: countably-paracompact
when: [rich]
value: true
status: lean
lean: TopologyByExample.TwinPatches.Carrier.countably_paracompact
lean_proof: 'TopologyByExample.TwinPatches.Carrier.countably_paracompact D h_rich'
---
For a decreasing sequence of closed sets in $X$ with empty
intersection there are [only countably many common projected
limits](../results/projected-limits.md). Thus the complements have
a [countable clopen refinement](../results/refinement.md).
The [expansion argument](../results/expansions.md) gives countable
paracompactness, which [passes to the closed carrier](../../../theorems/closed-subspace-countably-paracompact.md). $\blacksquare$
