---
name: A space that is an $\aleph$-space and a $k_{\omega,3}$-space does not have cardinality equal to $2^{\mathfrak c}$
kind: implication
hypotheses:
- aleph-space
- k-omega-3-space
conclusion: ~cardinality-2-to-c
status: lean
lean: TopologyByExample.ForbiddenTriples.T810
lean_proof: (fun hn ↦ @TopologyByExample.ForbiddenTriples.T810 _ _ h1 hn h2)
---
## Statement

If a space $X$ [is an $\aleph$-space](../properties/aleph-space.md) and [is a $k_{\omega,3}$-space](../properties/k-omega-3-space.md), then $X$ [does not have cardinality equal to $2^{\mathfrak c}$](../properties/cardinality-2-to-c.md).

## Proof

$X$ [is regular Hausdorff](aleph-space-implies-regular-hausdorff.md), [is regular](regular-hausdorff-implies-regular.md), and [is Hausdorff](regular-hausdorff-implies-t2.md). It follows that $X$ [is sober](t2-implies-sober.md), [is T₀](sober-implies-t0.md), and [has a σ-locally finite $k$-network](aleph-space-implies-sigma-locally-finite-k-network.md).

It follows that $X$ [has a σ-locally finite network](sigma-locally-finite-k-network-implies-sigma-locally-finite-network.md), [is a $k_{\omega,1}$-space](k-omega-3-space-implies-k-omega-1-space.md), and [is T₁](t2-implies-t1.md). It follows that $X$ [is hemicompact](k-omega-1-space-t1-implies-hemicompact.md), [is σ-compact](hemicompact-implies-sigma-compact.md), and [is Lindelöf](sigma-compact-implies-lindelof.md).

It follows that $X$ [has a countable network](sigma-locally-finite-network-lindelof-implies-countable-network.md), [has a separable metrizable compression](regular-t0-countable-network-implies-separable-compression.md), and [has cardinality at most $\mathfrak{c}$](separable-compression-implies-cardinality-at-most-c.md). It follows that $X$ [has cardinality less than $2^{\mathfrak c}$](at-most-c-implies-less-than-2-to-c.md).

Thus $X$ [does not have cardinality equal to $2^{\mathfrak c}$](cardinality-2-to-c-implies-not-cardinality-less-than-2-to-c.md). $\blacksquare$

## Examples

* [The Erdős star over the discrete power set of the reals](../spaces/power-set-erdos-star/index.md) is an $\aleph$-space and has cardinality equal to $2^{\mathfrak c}$.
* [The circle](../spaces/circle/index.md) is an $\aleph$-space and is a $k_{\omega,3}$-space.
* [The continuum cube](../spaces/continuum-cube/index.md) has cardinality equal to $2^{\mathfrak c}$ and is a $k_{\omega,3}$-space.
