---
name: Semi-Hausdorff spaces are T₁
kind: implication
hypotheses:
- semi-hausdorff
conclusion: t1
status: lean
lean: TopologyByExample.SemiHausdorffSpace.t1
cross_ids:
  pi-base:
  - T000419
---
## Statement

Semi-Hausdorff spaces are T₁.

## Proof

The complement of each singleton $\{y\}$ is a union of regular open neighbourhoods of the points other than $y$ and hence is open. $\blacksquare$
