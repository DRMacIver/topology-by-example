---
name: A space that is biconnected and a $k_{\omega,3}$-space is $\alpha_{4}$
kind: implication
hypotheses:
- biconnected
- k-omega-3-space
conclusion: alpha-4
status: lean
lean: TopologyByExample.ForbiddenTriples.T188
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T188 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is biconnected](../properties/biconnected.md) and [is a $k_{\omega,3}$-space](../properties/k-omega-3-space.md), then $X$ [is $\alpha_{4}$](../properties/alpha-4.md).

## Proof

$X$ [is a $k_{\omega,1}$-space](k-omega-3-space-implies-k-omega-1-space.md), [is normal Hausdorff](k-omega-3-space-implies-normal-hausdorff.md), and [is Hausdorff](normal-hausdorff-implies-t2.md). It follows that $X$ [is T₁](t2-implies-t1.md), [is hemicompact](k-omega-1-space-t1-implies-hemicompact.md), and [is σ-compact](hemicompact-implies-sigma-compact.md).

It follows that $X$ [is normal](normal-hausdorff-implies-normal.md) and [has at most one point](sigma-compact-t2-normal-biconnected-implies-subsingleton.md). By the [classification](subsingleton-characterisation.md), $X$ is homeomorphic to the [empty space](../spaces/empty-space/index.md) or the [one-point space](../spaces/one-point-space/index.md), so it is $\alpha_{4}$. $\blacksquare$

## Examples

* [The one-point compactification of the rationals](../spaces/opc-rationals/index.md) is not $\alpha_{4}$ and is biconnected.
* [The continuum cube](../spaces/continuum-cube/index.md) is not $\alpha_{4}$ and is a $k_{\omega,3}$-space.
* [The empty space](../spaces/empty-space/index.md) is biconnected and is a $k_{\omega,3}$-space.
