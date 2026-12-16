---
name: 'Ultraconnectedness from ultranormality'
kind: implication
hypotheses: [connected, ultranormal]
conclusion: ultraconnected
status: lean
lean: TopologyByExample.ultraconnected_of_ultranormal
cross_ids:
  pi-base: [T000769]
---
## Statement

Every connected ultranormal space is ultraconnected.

## Proof

If the closures of two points were disjoint, ultranormality would
separate them by a clopen set. This set and its complement would
disconnect the space.
$\blacksquare$
