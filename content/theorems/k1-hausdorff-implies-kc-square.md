---
name: A space that is $k_1$-Hausdorff has a KC square
kind: implication
hypotheses:
- k1-hausdorff
conclusion: kc-square
status: lean
lean: TopologyByExample.ForbiddenTriples.r7_1
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.r7_1 _ _ inferInstance hn)
---
## Statement

If a space $X$ [is $k_1$-Hausdorff](../properties/k1-hausdorff.md), then $X$ [has a KC square](../properties/kc-square.md).

## Proof

Every compact subspace of $X$ is Hausdorff by hypothesis and is
closed since [$k_1$-Hausdorff spaces are KC](k1-hausdorff-implies-kc-space.md).
These two conditions [characterise spaces with a KC square](../properties/kc-square.md). $\blacksquare$
