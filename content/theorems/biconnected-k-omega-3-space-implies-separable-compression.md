---
name: A space that is biconnected and a $k_{\omega,3}$-space has a separable metrizable compression
kind: implication
hypotheses:
- biconnected
- k-omega-3-space
conclusion: separable-compression
status: lean
lean: TopologyByExample.ForbiddenTriples.T790
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T790 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [is biconnected](../properties/biconnected.md) and [is a $k_{\omega,3}$-space](../properties/k-omega-3-space.md), then $X$ [has a separable metrizable compression](../properties/separable-compression.md).

## Proof

$X$ [is a $k_{\omega,1}$-space](k-omega-3-space-implies-k-omega-1-space.md), [is normal Hausdorff](k-omega-3-space-implies-normal-hausdorff.md), and [is Hausdorff](normal-hausdorff-implies-t2.md). It follows that $X$ [is T₁](t2-implies-t1.md), [is hemicompact](k-omega-1-space-t1-implies-hemicompact.md), and [is σ-compact](hemicompact-implies-sigma-compact.md).

It follows that $X$ [is normal](normal-hausdorff-implies-normal.md) and [has at most one point](sigma-compact-t2-normal-biconnected-implies-subsingleton.md). By the [classification](subsingleton-characterisation.md), $X$ is homeomorphic to the [empty space](../spaces/empty-space/index.md) or the [one-point space](../spaces/one-point-space/index.md), so it has a separable metrizable compression. $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) is biconnected and is a $k_{\omega,3}$-space.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is biconnected and does not have a separable metrizable compression.
* [Helly space](../spaces/helly-space/index.md) is a $k_{\omega,3}$-space and does not have a separable metrizable compression.
