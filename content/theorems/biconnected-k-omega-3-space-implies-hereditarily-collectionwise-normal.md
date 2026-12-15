---
name: A space that is biconnected and a $k_{\omega,3}$-space is hereditarily collectionwise normal
kind: implication
hypotheses:
- biconnected
- k-omega-3-space
conclusion: hereditarily-collectionwise-normal
status: lean
lean: TopologyByExample.ForbiddenTriples.T763
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T763 _ _ inferInstance hn h2)
---
## Statement

If a space $X$ [is biconnected](../properties/biconnected.md) and [is a $k_{\omega,3}$-space](../properties/k-omega-3-space.md), then $X$ [is hereditarily collectionwise normal](../properties/hereditarily-collectionwise-normal.md).

## Proof

$X$ [is a $k_{\omega,1}$-space](k-omega-3-space-implies-k-omega-1-space.md), [is normal Hausdorff](k-omega-3-space-implies-normal-hausdorff.md), and [is Hausdorff](normal-hausdorff-implies-t2.md). It follows that $X$ [is T₁](t2-implies-t1.md), [is hemicompact](k-omega-1-space-t1-implies-hemicompact.md), and [is σ-compact](hemicompact-implies-sigma-compact.md).

It follows that $X$ [is normal](normal-hausdorff-implies-normal.md) and [has at most one point](sigma-compact-t2-normal-biconnected-implies-subsingleton.md). By the [classification](subsingleton-characterisation.md), $X$ is homeomorphic to the [empty space](../spaces/empty-space/index.md) or the [one-point space](../spaces/one-point-space/index.md), so it is hereditarily collectionwise normal. $\blacksquare$

## Examples

* [The one-point compactification of the rationals](../spaces/opc-rationals/index.md) is biconnected and is not hereditarily collectionwise normal.
* [The empty space](../spaces/empty-space/index.md) is biconnected and is a $k_{\omega,3}$-space.
* [Helly space](../spaces/helly-space/index.md) is not hereditarily collectionwise normal and is a $k_{\omega,3}$-space.
