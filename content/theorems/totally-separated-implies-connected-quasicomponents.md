---
name: Totally separated spaces have connected quasicomponents
kind: implication
hypotheses:
- totally-separated
conclusion: connected-quasicomponents
status: lean
lean: TopologyByExample.ConnectedQuasicomponents.of_totallySeparated
cross_ids:
  pi-base:
  - T000934
---
## Statement

Totally separated spaces have connected quasicomponents.

## Proof

Each point can be separated from any other by a clopen set. Thus each quasicomponent is a singleton. $\blacksquare$
