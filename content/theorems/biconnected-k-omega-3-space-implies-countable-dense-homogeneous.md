---
name: A space that is biconnected and a $k_{\omega,3}$-space is countable dense homogeneous
kind: implication
hypotheses:
- biconnected
- k-omega-3-space
conclusion: countable-dense-homogeneous
status: lean
lean: TopologyByExample.ForbiddenTriples.T408
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T408 _ _ inferInstance hn h2)
---
## Statement

If a space $X$ [is biconnected](../properties/biconnected.md) and [is a $k_{\omega,3}$-space](../properties/k-omega-3-space.md), then $X$ [is countable dense homogeneous](../properties/countable-dense-homogeneous.md).

## Proof

$X$ [is a $k_{\omega,1}$-space](k-omega-3-space-implies-k-omega-1-space.md), [is normal Hausdorff](k-omega-3-space-implies-normal-hausdorff.md), and [is Hausdorff](normal-hausdorff-implies-t2.md). It follows that $X$ [is T₁](t2-implies-t1.md), [is hemicompact](k-omega-1-space-t1-implies-hemicompact.md), and [is σ-compact](hemicompact-implies-sigma-compact.md).

It follows that $X$ [is normal](normal-hausdorff-implies-normal.md) and [has at most one point](sigma-compact-t2-normal-biconnected-implies-subsingleton.md). By the [classification](subsingleton-characterisation.md), $X$ is homeomorphic to the [empty space](../spaces/empty-space/index.md) or the [one-point space](../spaces/one-point-space/index.md), so it is countable dense homogeneous. $\blacksquare$

## Examples

* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is biconnected and is not countable dense homogeneous.
* [The empty space](../spaces/empty-space/index.md) is biconnected and is a $k_{\omega,3}$-space.
* [The unit interval](../spaces/unit-interval/index.md) is not countable dense homogeneous and is a $k_{\omega,3}$-space.
