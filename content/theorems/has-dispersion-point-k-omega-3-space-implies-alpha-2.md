---
name: A space that has a dispersion point and is a $k_{\omega,3}$-space is $\alpha_{2}$
kind: implication
hypotheses:
- has-dispersion-point
- k-omega-3-space
conclusion: alpha-2
status: lean
lean: TopologyByExample.ForbiddenTriples.T066
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T066 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [has a dispersion point](../properties/has-dispersion-point.md) and [is a $k_{\omega,3}$-space](../properties/k-omega-3-space.md), then $X$ [is $\alpha_{2}$](../properties/alpha-2.md).

## Proof

$X$ [is a $k_{\omega,1}$-space](k-omega-3-space-implies-k-omega-1-space.md), [is normal Hausdorff](k-omega-3-space-implies-normal-hausdorff.md), and [is Hausdorff](normal-hausdorff-implies-t2.md). It follows that $X$ [is T₁](t2-implies-t1.md), [is hemicompact](k-omega-1-space-t1-implies-hemicompact.md), and [is σ-compact](hemicompact-implies-sigma-compact.md).

It follows that $X$ [is normal](normal-hausdorff-implies-normal.md), [is biconnected](dispersion-point-implies-biconnected.md), and [has at most one point](sigma-compact-t2-normal-biconnected-implies-subsingleton.md). By the [classification](subsingleton-characterisation.md), $X$ is homeomorphic to the [empty space](../spaces/empty-space/index.md) or the [one-point space](../spaces/one-point-space/index.md), so it is $\alpha_{2}$. $\blacksquare$

## Examples

* [The one-point compactification of the rationals](../spaces/opc-rationals/index.md) is not $\alpha_{2}$ and has a dispersion point.
* [The continuum cube](../spaces/continuum-cube/index.md) is not $\alpha_{2}$ and is a $k_{\omega,3}$-space.
* [The one-point space](../spaces/one-point-space/index.md) has a dispersion point and is a $k_{\omega,3}$-space.
