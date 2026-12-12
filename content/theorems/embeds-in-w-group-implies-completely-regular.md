---
name: Subspaces of topological $W$-groups are completely regular
kind: implication
hypotheses:
- embeds-in-w-group
conclusion: completely-regular
status: lean
lean: TopologyByExample.EmbedsInWGroup.completelyRegular
cross_ids:
  pi-base:
  - T000478
---
## Statement

Subspaces of topological $W$-groups are completely regular.

## Proof

A topological group has a compatible uniformity. Its restriction to any subspace induces the subspace topology, giving complete regularity. $\blacksquare$
