---
property: countable-homeomorphism-group
value: false
status: lean
lean: TopologyByExample.homeomorphism_group_of_marked_frontier_subset
when: [noncritical]
lean_proof: '(TopologyByExample.homeomorphism_group_of_marked_frontier_subset h_noncritical Subset.rfl (TopologyByExample.isClosed_markedMandelbrotSet z).frontier_subset (TopologyByExample.perfect_frontier_markedMandelbrotSet z)).1'
---
A [clopen Cantor part](../results/actions.md) admits all translations by
binary sequences under coordinatewise addition modulo two. Extending
each translation by the identity gives uncountably many homeomorphisms. $\blacksquare$
