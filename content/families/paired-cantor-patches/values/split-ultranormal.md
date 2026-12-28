---
property: ultranormal
when: [slice, split]
value: true
status: lean
lean: TopologyByExample.TwinPatches.Carrier.split_ultranormal
lean_proof: 'TopologyByExample.TwinPatches.Carrier.split_ultranormal D h_split h_slice'
---
Use the [two-slice refinement](../results/split-refinement.md)
and [disjointize it](../results/separation.md) for the complements
of the two closed sets. This separates them by a clopen set in
$X$ and hence also in the closed carrier. $\blacksquare$
