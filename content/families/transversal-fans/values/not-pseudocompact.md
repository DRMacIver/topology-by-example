---
property: pseudocompact
when: [full]
value: false
status: lean
lean: TopologyByExample.TransversalFans.Data.Full.not_pseudocompact
lean_proof: 'by let := h_full.1; exact TopologyByExample.TransversalFans.Data.Full.not_pseudocompact h_full.2'
---
The [level-zero nodes](../results/large-levels.md)
form an infinite [clopen discrete set](../results/levels.md).
Choose distinct nodes $u_n$ there. The function taking value
$n$ at $u_n$ and zero elsewhere is continuous and unbounded. $\blacksquare$
