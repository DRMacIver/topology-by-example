---
name: A space that is biconnected and a $k_{\omega,3}$-space is locally simply connected
kind: implication
hypotheses:
- biconnected
- k-omega-3-space
conclusion: locally-simply-connected
status: lean
lean: TopologyByExample.ForbiddenTriples.T739
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T739 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [is biconnected](../properties/biconnected.md) and [is a $k_{\omega,3}$-space](../properties/k-omega-3-space.md), then $X$ [is locally simply connected](../properties/locally-simply-connected.md).

## Proof

$X$ [is a $k_{\omega,1}$-space](k-omega-3-space-implies-k-omega-1-space.md), [is normal Hausdorff](k-omega-3-space-implies-normal-hausdorff.md), and [is Hausdorff](normal-hausdorff-implies-t2.md). It follows that $X$ [is T₁](t2-implies-t1.md), [is hemicompact](k-omega-1-space-t1-implies-hemicompact.md), and [is σ-compact](hemicompact-implies-sigma-compact.md).

It follows that $X$ [is normal](normal-hausdorff-implies-normal.md) and [has at most one point](sigma-compact-t2-normal-biconnected-implies-subsingleton.md). By the [classification](subsingleton-characterisation.md), $X$ is homeomorphic to the [empty space](../spaces/empty-space/index.md) or the [one-point space](../spaces/one-point-space/index.md), so it is locally orderable and is locally path connected.

It follows that $X$ [is locally contractible](locally-orderable-locally-path-connected-implies-locally-contractible.md). Thus $X$ [is locally simply connected](locally-contractible-implies-locally-simply-connected.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) is biconnected and is a $k_{\omega,3}$-space.
* [The Erdős star](../spaces/erdos-star/index.md) is biconnected and is not locally simply connected.
* [The Cantor set](../spaces/cantor-set/index.md) is a $k_{\omega,3}$-space and is not locally simply connected.
