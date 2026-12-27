---
property: nontrivial-point-stabilizers
value: true
status: lean
lean: TopologyByExample.nontrivial_stabilisers_of_marked_frontier_subset
when: [noncritical]
lean_proof: 'TopologyByExample.nontrivial_stabilisers_of_marked_frontier_subset h_noncritical (TopologyByExample.isClosed_markedMandelbrotSet z).frontier_subset Subset.rfl (TopologyByExample.perfect_markedMandelbrotSet z)'
---
Take the [action fixing a finite set](../results/actions.md) for the group of
order two and the singleton consisting of the prescribed point. The
nonidentity element acts nontrivially. $\blacksquare$
