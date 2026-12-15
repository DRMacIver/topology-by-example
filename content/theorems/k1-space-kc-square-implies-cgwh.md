---
name: A space that is a $k_1$-space and has a KC square is CGWH
kind: implication
hypotheses:
- k1-space
- kc-square
conclusion: cgwh
status: lean
lean: TopologyByExample.ForbiddenTriples.T206
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T206 _ _ hn inferInstance inferInstance)
---
## Statement

If a space $X$ [is a $k_1$-space](../properties/k1-space.md) and [has a KC square](../properties/kc-square.md), then $X$ [is CGWH](../properties/cgwh.md).

## Proof

$X$ [is $k_1$-Hausdorff](kc-square-implies-k1-hausdorff.md), [is a $k_3$-space](k1-space-k1-hausdorff-implies-k3-space.md), and [is compactly generated](k3-space-implies-k2-space.md). It follows that $X$ [is KC](kc-square-implies-kc.md) and [is weak Hausdorff](kc-space-implies-weak-hausdorff.md).

Thus $X$ [is CGWH](k2-space-weak-hausdorff-implies-cgwh.md). $\blacksquare$

## Examples

* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is not CGWH and is a $k_1$-space.
* [The club fan](../spaces/club-fan/index.md) is not CGWH and has a KC square.
* [The circle](../spaces/circle/index.md) is a $k_1$-space and has a KC square.
