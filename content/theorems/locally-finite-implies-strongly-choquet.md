---
name: Locally finite spaces are strongly Choquet
kind: implication
hypotheses:
- locally-finite
conclusion: strongly-choquet
status: lean
lean: TopologyByExample.StronglyChoquetSpace.locally_finite
cross_ids:
  pi-base:
  - T000647
---
## Statement

Locally finite spaces are strongly Choquet.

## Proof

Choose a finite open neighbourhood inside the first move. All subsequent marked neighbourhoods form a decreasing sequence of nonempty finite sets and hence have a common point. $\blacksquare$
