---
name: Noetherian $R_1$ spaces have partition topologies
kind: implication
hypotheses: [noetherian, r1]
conclusion: partition-topology
status: lean
lean: TopologyByExample.PartitionTopologySpace.of_noetherian_r1
cross_ids:
  pi-base: [T000659]
---
## Statement

Every Noetherian $R_1$ space has a partition topology.

## Proof

Identify topologically indistinguishable points. The quotient is
Hausdorff by $R_1$. Each open set of the original space is compact
by the Noetherian property, so its image in the quotient is compact
and hence closed. The original open set is the full preimage of that
image and is therefore closed. $\blacksquare$
