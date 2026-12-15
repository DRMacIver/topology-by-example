---
name: A space that is compact and $k_1$-Hausdorff is strongly Choquet
kind: implication
hypotheses:
- compact
- k1-hausdorff
conclusion: strongly-choquet
status: lean
lean: TopologyByExample.ForbiddenTriples.T099
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T099 _ _ inferInstance inferInstance hn)
---
## Statement

If a space $X$ [is compact](../properties/compact.md) and [is $k_1$-Hausdorff](../properties/k1-hausdorff.md), then $X$ [is strongly Choquet](../properties/strongly-choquet.md).

## Proof

$X$ [is weakly locally compact](compact-implies-weakly-locally-compact.md), [is a $k_{\omega,1}$-space](compact-implies-k-omega-1-space.md), and [is a $k_{\omega,3}$-space](k-omega-1-space-k1-hausdorff-implies-k-omega-3-space.md). It follows that $X$ [is normal Hausdorff](k-omega-3-space-implies-normal-hausdorff.md), [is Hausdorff](normal-hausdorff-implies-t2.md), and [is R₁](t2-implies-r1.md).

Thus $X$ [is strongly Choquet](weakly-locally-compact-r1-implies-strongly-choquet.md). $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) is compact and is $k_1$-Hausdorff.
* [Chen's core-compact dcpo](../spaces/chen-dcpo/index.md) is compact and is not strongly Choquet.
* [The space of rational numbers](../spaces/rationals/index.md) is $k_1$-Hausdorff and is not strongly Choquet.
