---
name: Lindelöf $G_\delta$ spaces are hereditarily Lindelöf
kind: implication
hypotheses:
- gdelta-space
- lindelof
conclusion: hereditarily-lindelof
status: lean
lean: TopologyByExample.GDeltaSpace.hereditarilyLindelof
cross_ids:
  pi-base:
  - T000255
---
## Statement

Lindelöf $G_\delta$ spaces are hereditarily Lindelöf.

## Proof

Each open set is a countable union of closed Lindelöf subspaces and hence is Lindelöf. Any cover of a subspace by ambient open sets covers their open union and therefore has a countable subcover. $\blacksquare$
