---
name: Spaces with open components have connected quasicomponents
kind: implication
hypotheses:
- open-components
conclusion: connected-quasicomponents
status: lean
lean: TopologyByExample.ConnectedQuasicomponents.of_openComponents
cross_ids:
  pi-base:
  - T000932
---
## Statement

Spaces with open components have connected quasicomponents.

## Proof

Components are always closed. If they are also open then each point has a clopen neighbourhood consisting of its component alone. $\blacksquare$
