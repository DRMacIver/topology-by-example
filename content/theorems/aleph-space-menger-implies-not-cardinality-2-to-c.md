---
name: A space that is an $\aleph$-space and Menger does not have cardinality equal to $2^{\mathfrak c}$
kind: implication
hypotheses:
- aleph-space
- menger
conclusion: ~cardinality-2-to-c
status: lean
lean: TopologyByExample.ForbiddenTriples.T284
lean_proof: (fun hn ↦ @TopologyByExample.ForbiddenTriples.T284 _ _ h1 hn h2)
---
## Statement

If a space $X$ [is an $\aleph$-space](../properties/aleph-space.md) and [is Menger](../properties/menger.md), then $X$ [does not have cardinality equal to $2^{\mathfrak c}$](../properties/cardinality-2-to-c.md).

## Proof

$X$ [is regular Hausdorff](aleph-space-implies-regular-hausdorff.md), [is regular](regular-hausdorff-implies-regular.md), and [is Hausdorff](regular-hausdorff-implies-t2.md). It follows that $X$ [is sober](t2-implies-sober.md), [is T₀](sober-implies-t0.md), and [has a σ-locally finite $k$-network](aleph-space-implies-sigma-locally-finite-k-network.md).

It follows that $X$ [has a σ-locally finite network](sigma-locally-finite-k-network-implies-sigma-locally-finite-network.md), [is Lindelöf](menger-implies-lindelof.md), and [has a countable network](sigma-locally-finite-network-lindelof-implies-countable-network.md). It follows that $X$ [has a separable metrizable compression](regular-t0-countable-network-implies-separable-compression.md), [has cardinality at most $\mathfrak{c}$](separable-compression-implies-cardinality-at-most-c.md), and [has cardinality less than $2^{\mathfrak c}$](at-most-c-implies-less-than-2-to-c.md).

Thus $X$ [does not have cardinality equal to $2^{\mathfrak c}$](cardinality-2-to-c-implies-not-cardinality-less-than-2-to-c.md). $\blacksquare$

## Examples

* [The Erdős star over the discrete power set of the reals](../spaces/power-set-erdos-star/index.md) is an $\aleph$-space and has cardinality equal to $2^{\mathfrak c}$.
* [The circle](../spaces/circle/index.md) is an $\aleph$-space and is Menger.
* [The continuum cube](../spaces/continuum-cube/index.md) has cardinality equal to $2^{\mathfrak c}$ and is Menger.
