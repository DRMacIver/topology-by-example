---
name: Spaces with a generic point are strongly Choquet
kind: implication
hypotheses:
- has-generic-point
conclusion: strongly-choquet
status: lean
lean: TopologyByExample.StronglyChoquetSpace.generic
cross_ids:
  pi-base:
  - T000617
---
## Statement

Spaces with a generic point are strongly Choquet.

## Proof

Every nonempty open set contains the generic point, which therefore belongs to the intersection in every play. $\blacksquare$
