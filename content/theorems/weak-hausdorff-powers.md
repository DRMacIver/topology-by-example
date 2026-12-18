---
name: Powers of weak Hausdorff spaces
kind: general
concerns: {properties: [weak-hausdorff]}
status: lean
lean: TopologyByExample.EvaluationGlue.power
---
## Statement

Every power of a [weak Hausdorff](../properties/weak-hausdorff.md)
space is weak Hausdorff.

## Proof

Let $f:K\to X^I$ be continuous with $K$ compact Hausdorff. The
coordinate images $T_i$ are closed in $X$ and
[Hausdorff](weak-hausdorff-compact-hausdorff-image.md).
Thus $f(K)$ is compact in the Hausdorff product $\prod_i T_i$,
so is closed in that product and hence in $X^I$. $\blacksquare$
