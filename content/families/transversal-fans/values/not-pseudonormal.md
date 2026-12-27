---
property: pseudonormal
when: [full]
value: false
status: lean
lean: TopologyByExample.TransversalFans.Data.Full.not_pseudonormal
lean_proof: 'by let := h_full.1; exact TopologyByExample.TransversalFans.Data.Full.not_pseudonormal h_full.2'
---
Use the [countable set of branches](../results/binary.md)
whose tips cannot be screened from the other tips. Both sets of
tips are [closed](../results/tips.md). Disjoint open neighbourhoods
of the two sets would give a cutoff at each tip inside the
corresponding open set, contradicting the stated obstruction. $\blacksquare$
