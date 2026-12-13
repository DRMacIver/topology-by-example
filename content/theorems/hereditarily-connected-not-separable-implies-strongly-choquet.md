---
name: Nonseparable hereditarily connected spaces are strongly Choquet
kind: implication
hypotheses:
- hereditarily-connected
- ~separable
conclusion: strongly-choquet
status: lean
lean: TopologyByExample.StronglyChoquetSpace.chain
cross_ids:
  pi-base:
  - T000646
---
## Statement

Nonseparable hereditarily connected spaces are strongly Choquet.

## Proof

Choose a nonempty open set missing the countable set of marked points. As the open sets form a chain and every marked set contains its marked point, the chosen open set is contained in them all. $\blacksquare$
