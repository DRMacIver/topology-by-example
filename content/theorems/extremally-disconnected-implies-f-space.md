---
name: Extremally disconnected spaces are F-spaces
kind: implication
hypotheses:
- extremally-disconnected
conclusion: f-space
status: lean
lean: TopologyByExample.CompactHausdorff.extremallyDisconnected_fSpace
---
## Statement

Every [extremally disconnected](../properties/extremally-disconnected.md) space is an [F-space](../properties/f-space.md).

## Proof

Cozero sets are open, and in an extremally disconnected space the closure of an open set is open; hence any two disjoint open sets have disjoint closures. $\blacksquare$
