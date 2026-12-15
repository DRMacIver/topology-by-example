---
name: A space that is a σ-space and strategically Menger does not have cardinality equal to $2^{\mathfrak c}$
kind: implication
hypotheses:
- sigma-space
- strategically-menger
conclusion: ~cardinality-2-to-c
status: lean
lean: TopologyByExample.ForbiddenTriples.T291
lean_proof: (fun hn ↦ @TopologyByExample.ForbiddenTriples.T291 _ _ hn h1 h2)
---
## Statement

If a space $X$ [is a σ-space](../properties/sigma-space.md) and [is strategically Menger](../properties/strategically-menger.md), then $X$ [does not have cardinality equal to $2^{\mathfrak c}$](../properties/cardinality-2-to-c.md).

## Proof

$X$ [is regular Hausdorff](sigma-space-implies-regular-hausdorff.md), [is regular](regular-hausdorff-implies-regular.md), and [is Hausdorff](regular-hausdorff-implies-t2.md). It follows that $X$ [is sober](t2-implies-sober.md), [is T₀](sober-implies-t0.md), and [has a σ-locally finite network](sigma-space-implies-sigma-locally-finite-network.md).

It follows that $X$ [is Menger](strategically-menger-implies-menger.md), [is Lindelöf](menger-implies-lindelof.md), and [has a countable network](sigma-locally-finite-network-lindelof-implies-countable-network.md). It follows that $X$ [has a separable metrizable compression](regular-t0-countable-network-implies-separable-compression.md), [has cardinality at most $\mathfrak{c}$](separable-compression-implies-cardinality-at-most-c.md), and [has cardinality less than $2^{\mathfrak c}$](at-most-c-implies-less-than-2-to-c.md).

Thus $X$ [does not have cardinality equal to $2^{\mathfrak c}$](cardinality-2-to-c-implies-not-cardinality-less-than-2-to-c.md). $\blacksquare$

## Examples

* [The Erdős star over the discrete power set of the reals](../spaces/power-set-erdos-star/index.md) has cardinality equal to $2^{\mathfrak c}$ and is a σ-space.
* [The continuum cube](../spaces/continuum-cube/index.md) has cardinality equal to $2^{\mathfrak c}$ and is strategically Menger.
* [The circle](../spaces/circle/index.md) is a σ-space and is strategically Menger.
