---
name: A space that is biconnected and a $k_{\omega,3}$-space does not have cardinality equal to $\mathfrak{c}$
kind: implication
hypotheses:
- biconnected
- k-omega-3-space
conclusion: ~cardinality-c
status: lean
lean: TopologyByExample.ForbiddenTriples.T275
lean_proof: (fun hn ↦ @TopologyByExample.ForbiddenTriples.T275 _ _ inferInstance hn h2)
---
## Statement

If a space $X$ [is biconnected](../properties/biconnected.md) and [is a $k_{\omega,3}$-space](../properties/k-omega-3-space.md), then $X$ [does not have cardinality equal to $\mathfrak{c}$](../properties/cardinality-c.md).

## Proof

$X$ [is a $k_{\omega,1}$-space](k-omega-3-space-implies-k-omega-1-space.md), [is normal Hausdorff](k-omega-3-space-implies-normal-hausdorff.md), and [is Hausdorff](normal-hausdorff-implies-t2.md). It follows that $X$ [is T₁](t2-implies-t1.md), [is hemicompact](k-omega-1-space-t1-implies-hemicompact.md), and [is σ-compact](hemicompact-implies-sigma-compact.md).

It follows that $X$ [is normal](normal-hausdorff-implies-normal.md) and [has at most one point](sigma-compact-t2-normal-biconnected-implies-subsingleton.md). By the [classification](subsingleton-characterisation.md), $X$ is homeomorphic to the [empty space](../spaces/empty-space/index.md) or the [one-point space](../spaces/one-point-space/index.md), so it does not have cardinality equal to $\mathfrak{c}$. $\blacksquare$

## Examples

* [The Erdős star](../spaces/erdos-star/index.md) is biconnected and has cardinality equal to $\mathfrak{c}$.
* [The empty space](../spaces/empty-space/index.md) is biconnected and is a $k_{\omega,3}$-space.
* [The circle](../spaces/circle/index.md) has cardinality equal to $\mathfrak{c}$ and is a $k_{\omega,3}$-space.
