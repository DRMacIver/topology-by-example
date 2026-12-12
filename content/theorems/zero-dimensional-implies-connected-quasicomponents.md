---
name: Zero-dimensional spaces have connected quasicomponents
kind: implication
hypotheses:
- zero-dimensional
conclusion: connected-quasicomponents
status: lean
lean: TopologyByExample.ConnectedQuasicomponents.of_zeroDimensional
cross_ids:
  pi-base:
  - T000935
---
## Statement

Zero-dimensional spaces have connected quasicomponents.

## Proof

The complement of a component is open. Around each point in that complement take a clopen neighbourhood inside it. The complement of this neighbourhood is a clopen set containing the component and missing the given point. $\blacksquare$
