---
name: Hausdorff spaces have KC squares
kind: implication
hypotheses: [t2]
conclusion: kc-square
status: lean
lean: TopologyByExample.kcSquare_of_t2Space
---
## Statement

Every [Hausdorff](../properties/t2.md) space has a [KC square](../properties/kc-square.md).

## Proof

The product of two Hausdorff spaces is Hausdorff, and every
[Hausdorff space is KC](t2-implies-kc.md). $\blacksquare$
