---
name: A space that has a dispersion point and is a $k_{\omega,3}$-space does not have cardinality equal to $2^{\mathfrak c}$
kind: implication
hypotheses:
- ~dispersion-free
- k-omega-3-space
conclusion: ~cardinality-2-to-c
status: lean
lean: TopologyByExample.ForbiddenTriples.T658
lean_proof: (fun hn ↦ @TopologyByExample.ForbiddenTriples.T658 _ _ hn h1 h2)
---
## Statement

If a space $X$ [has a dispersion point](../properties/dispersion-free.md) and [is a $k_{\omega,3}$-space](../properties/k-omega-3-space.md), then $X$ [does not have cardinality equal to $2^{\mathfrak c}$](../properties/cardinality-2-to-c.md).

## Proof

$X$ [is a $k_{\omega,1}$-space](k-omega-3-space-implies-k-omega-1-space.md), [is normal Hausdorff](k-omega-3-space-implies-normal-hausdorff.md), and [is Hausdorff](normal-hausdorff-implies-t2.md). It follows that $X$ [is T₁](t2-implies-t1.md), [is hemicompact](k-omega-1-space-t1-implies-hemicompact.md), and [is σ-compact](hemicompact-implies-sigma-compact.md).

It follows that $X$ [is normal](normal-hausdorff-implies-normal.md), [has a dispersion point](not-has-dispersion-point-implies-dispersion-free.md), and [is biconnected](dispersion-point-implies-biconnected.md). It follows that $X$ [has at most one point](sigma-compact-t2-normal-biconnected-implies-subsingleton.md).

By the [classification](subsingleton-characterisation.md), $X$ is homeomorphic to the [empty space](../spaces/empty-space/index.md) or the [one-point space](../spaces/one-point-space/index.md), so it has cardinality less than $2^{\mathfrak c}$. Thus $X$ [does not have cardinality equal to $2^{\mathfrak c}$](cardinality-2-to-c-implies-not-cardinality-less-than-2-to-c.md). $\blacksquare$

## Examples

* [The Erdős star over the discrete power set of the reals](../spaces/power-set-erdos-star/index.md) has cardinality equal to $2^{\mathfrak c}$ and has a dispersion point.
* [The continuum cube](../spaces/continuum-cube/index.md) has cardinality equal to $2^{\mathfrak c}$ and is a $k_{\omega,3}$-space.
* [The one-point space](../spaces/one-point-space/index.md) has a dispersion point and is a $k_{\omega,3}$-space.
