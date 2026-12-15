---
name: A space that has a countable $k$-network and is a $k_{\omega,3}$-space has a $G_\delta$-diagonal
kind: implication
hypotheses:
- countable-k-network
- k-omega-3-space
conclusion: gdelta-diagonal
status: lean
lean: TopologyByExample.ForbiddenTriples.T137
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T137 _ _ inferInstance hn h2)
---
## Statement

If a space $X$ [has a countable $k$-network](../properties/countable-k-network.md) and [is a $k_{\omega,3}$-space](../properties/k-omega-3-space.md), then $X$ [has a $G_\delta$-diagonal](../properties/gdelta-diagonal.md).

## Proof

$X$ [is normal Hausdorff](k-omega-3-space-implies-normal-hausdorff.md), [is Hausdorff](normal-hausdorff-implies-t2.md), and [is T₁](t2-implies-t1.md). It follows that $X$ [is normal](normal-hausdorff-implies-normal.md), [is pseudonormal](normal-implies-pseudonormal.md), and [is regular](t1-pseudonormal-implies-regular.md).

It follows that $X$ [is sober](t2-implies-sober.md), [is T₀](sober-implies-t0.md), and [has a countable network](countable-k-network-implies-countable-network.md). It follows that $X$ [has a separable metrizable compression](regular-t0-countable-network-implies-separable-compression.md) and [is submetrizable](separable-compression-implies-submetrizable.md).

Thus $X$ [has a $G_\delta$-diagonal](submetrizable-implies-gdelta-diagonal.md). $\blacksquare$

## Examples

* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) has a countable $k$-network and does not have a $G_\delta$-diagonal.
* [The circle](../spaces/circle/index.md) has a countable $k$-network and is a $k_{\omega,3}$-space.
* [The long circle](../spaces/long-circle/index.md) does not have a $G_\delta$-diagonal and is a $k_{\omega,3}$-space.
