---
name: Subspaces of topological $W$-groups are $W$-spaces
kind: implication
hypotheses:
- embeds-in-w-group
conclusion: w-space
status: lean
lean: TopologyByExample.EmbedsInWGroup.wSpace
cross_ids:
  pi-base:
  - T000479
---
## Statement

Subspaces of topological $W$-groups are $W$-spaces.

## Proof

Restrict each move of the ambient strategy to the subspace. All replies are legal in the ambient space, so they converge to the designated point in the subspace. $\blacksquare$
