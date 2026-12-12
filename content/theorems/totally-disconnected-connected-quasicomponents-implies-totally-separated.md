---
name: Totally disconnected spaces with connected quasicomponents are totally separated
kind: implication
hypotheses:
- totally-disconnected
- connected-quasicomponents
conclusion: totally-separated
status: lean
lean: TopologyByExample.ConnectedQuasicomponents.totallySeparated
cross_ids:
  pi-base:
  - T000936
---
## Statement

Totally disconnected spaces with connected quasicomponents are totally separated.

## Proof

Every component is a singleton, so the same is true of every quasicomponent. Hence each pair of distinct points is separated by a clopen set. $\blacksquare$
