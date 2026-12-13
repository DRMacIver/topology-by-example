---
name: Pseudometrizable spaces are proximal
kind: implication
hypotheses:
- pseudometrizable
conclusion: proximal
status: lean
lean: TopologyByExample.ProximalSpace.of_pseudometrizable
cross_ids:
  pi-base:
  - T000177
---
## Statement

Pseudometrizable spaces are proximal.

## Proof

In a compatible pseudometric, use the entourages $d(x,y)<1/(n+1)$. Any point in all the resulting balls is a limit of the sequence. $\blacksquare$
