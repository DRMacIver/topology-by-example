---
name: A space that is a $k_{\omega,1}$-space and has a KC square is CGWH
kind: implication
hypotheses:
- k-omega-1-space
- kc-square
conclusion: cgwh
status: lean
lean: TopologyByExample.ForbiddenTriples.T801
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T801 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is a $k_{\omega,1}$-space](../properties/k-omega-1-space.md) and [has a KC square](../properties/kc-square.md), then $X$ [is CGWH](../properties/cgwh.md).

## Proof

$X$ [is a $k_1$-space](k-omega-1-space-implies-k1-space.md), [is $k_1$-Hausdorff](kc-square-implies-k1-hausdorff.md), and [is a $k_3$-space](k1-space-k1-hausdorff-implies-k3-space.md). It follows that $X$ [is compactly generated](k3-space-implies-k2-space.md), [is KC](kc-square-implies-kc.md), and [is weak Hausdorff](kc-space-implies-weak-hausdorff.md).

Thus $X$ [is CGWH](k2-space-weak-hausdorff-implies-cgwh.md). $\blacksquare$

## Examples

* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is not CGWH and is a $k_{\omega,1}$-space.
* [The club fan](../spaces/club-fan/index.md) is not CGWH and has a KC square.
* [The circle](../spaces/circle/index.md) is a $k_{\omega,1}$-space and has a KC square.
