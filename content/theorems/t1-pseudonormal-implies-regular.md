---
name: Pseudonormal T₁ spaces are regular
kind: implication
hypotheses:
- t1
- pseudonormal
conclusion: regular
status: lean
lean: TopologyByExample.PseudonormalSpace.regular
cross_ids:
  pi-base:
  - T000402
---
## Statement

Pseudonormal T₁ spaces are regular.

## Proof

Given a point outside a closed set, apply pseudonormality to its closed singleton and the given set. $\blacksquare$
