---
name: Weak Hausdorff spaces are T₁
kind: implication
hypotheses: [weak-hausdorff]
conclusion: t1
status: lean
lean: TopologyByExample.t1_of_weakHausdorff
---
## Statement

Every [weak Hausdorff](../properties/weak-hausdorff.md) space is [T₁](../properties/t1.md).

## Proof

Each singleton is the continuous image of a one-point space, which is compact Hausdorff. $\blacksquare$
