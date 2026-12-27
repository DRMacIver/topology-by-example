---
property: countably-metacompact
when: [rich]
value: true
status: lean
lean: TopologyByExample.FibrePatches.Carrier.countably_metacompact
lean_proof: 'TopologyByExample.FibrePatches.Carrier.countably_metacompact D h_rich'
---
In $X$ let $F_n$ decrease through closed sets to the empty set.
Take a [countable closed refinement](../results/refinements.md)
$(W_i)$ of the cover by their complements. Delete from $X$ the
union of all $W_i$ with $i\le n$ and $W_i\cap F_n=\varnothing$.
The remaining open set $G_n$ contains $F_n$. Each point is in
some $W_i$, which is eventually deleted, so $\bigcap_nG_n=\varnothing$.
The [open envelope criterion](../../../theorems/countably-metacompact-open-envelopes-converse.md)
gives countable metacompactness of $X$. It
[passes to the closed carrier](../../../theorems/closed-subspace-countably-metacompact.md). $\blacksquare$
