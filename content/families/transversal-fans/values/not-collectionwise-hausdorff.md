---
property: collectionwise-hausdorff
when: [full]
value: false
status: lean
lean: TopologyByExample.TransversalFans.Data.Full.not_cwh
lean_proof: 'by let := h_full.1; exact TopologyByExample.TransversalFans.Data.Full.not_cwh h_full.2'
---
The [tips](../results/tips.md) are closed discrete.
Pairwise disjoint open neighbourhoods would allow us to choose
cutoffs making all the basic tip neighbourhoods disjoint. The
[binary branches](../results/binary.md) rule this out. $\blacksquare$
