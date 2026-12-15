---
name: A space that is a $k_{\omega,3}$-space and a σ-space does not have cardinality equal to $2^{\mathfrak c}$
kind: implication
hypotheses:
- k-omega-3-space
- sigma-space
conclusion: ~cardinality-2-to-c
status: lean
lean: TopologyByExample.ForbiddenTriples.T813
lean_proof: (fun hn ↦ @TopologyByExample.ForbiddenTriples.T813 _ _ hn h1 h2)
---
## Statement

If a space $X$ [is a $k_{\omega,3}$-space](../properties/k-omega-3-space.md) and [is a σ-space](../properties/sigma-space.md), then $X$ [does not have cardinality equal to $2^{\mathfrak c}$](../properties/cardinality-2-to-c.md).

## Proof

$X$ [is regular Hausdorff](sigma-space-implies-regular-hausdorff.md), [is regular](regular-hausdorff-implies-regular.md), and [is Hausdorff](regular-hausdorff-implies-t2.md). It follows that $X$ [is sober](t2-implies-sober.md), [is T₀](sober-implies-t0.md), and [has a σ-locally finite network](sigma-space-implies-sigma-locally-finite-network.md).

It follows that $X$ [is a $k_{\omega,1}$-space](k-omega-3-space-implies-k-omega-1-space.md), [is T₁](t2-implies-t1.md), and [is hemicompact](k-omega-1-space-t1-implies-hemicompact.md). It follows that $X$ [is σ-compact](hemicompact-implies-sigma-compact.md), [is Lindelöf](sigma-compact-implies-lindelof.md), and [has a countable network](sigma-locally-finite-network-lindelof-implies-countable-network.md).

It follows that $X$ [has a separable metrizable compression](regular-t0-countable-network-implies-separable-compression.md), [has cardinality at most $\mathfrak{c}$](separable-compression-implies-cardinality-at-most-c.md), and [has cardinality less than $2^{\mathfrak c}$](at-most-c-implies-less-than-2-to-c.md). Thus $X$ [does not have cardinality equal to $2^{\mathfrak c}$](cardinality-2-to-c-implies-not-cardinality-less-than-2-to-c.md). $\blacksquare$

## Examples

* [The continuum cube](../spaces/continuum-cube/index.md) has cardinality equal to $2^{\mathfrak c}$ and is a $k_{\omega,3}$-space.
* [The Erdős star over the discrete power set of the reals](../spaces/power-set-erdos-star/index.md) has cardinality equal to $2^{\mathfrak c}$ and is a σ-space.
* [The circle](../spaces/circle/index.md) is a $k_{\omega,3}$-space and is a σ-space.
