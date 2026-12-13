---
name: KC spaces are weak Hausdorff
kind: implication
hypotheses: [kc-space]
conclusion: weak-hausdorff
status: lean
lean: TopologyByExample.weakHausdorff_of_kc
---
## Statement

Every [KC](../properties/kc-space.md) space is [weak Hausdorff](../properties/weak-hausdorff.md).

## Proof

The continuous image of a compact Hausdorff space is compact and hence closed in a KC space. $\blacksquare$
