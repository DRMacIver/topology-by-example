---
name: A semi-Hausdorff space with at least two points cannot be hyperconnected
kind: implication
hypotheses:
- semi-hausdorff
- ~subsingleton
conclusion: ~hyperconnected
status: lean
lean: TopologyByExample.SemiHausdorffSpace.not_hyperconnected
cross_ids:
  pi-base:
  - T000422
---
## Statement

A semi-Hausdorff space with at least two points cannot be hyperconnected.

## Proof

In a hyperconnected space every nonempty open set is dense. Hence the only nonempty regular open set is the whole space, which cannot separate two points. $\blacksquare$
