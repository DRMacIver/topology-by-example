---
name: A space that is an $\aleph$-space and strategically k-Menger has cardinality less than $2^{\mathfrak c}$
kind: implication
hypotheses:
- aleph-space
- strategically-k-menger
conclusion: cardinality-less-than-2-to-c
status: lean
lean: TopologyByExample.ForbiddenTriples.T117
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T117 _ _ h1 hn h2)
---
## Statement

If a space $X$ [is an $\aleph$-space](../properties/aleph-space.md) and [is strategically k-Menger](../properties/strategically-k-menger.md), then $X$ [has cardinality less than $2^{\mathfrak c}$](../properties/cardinality-less-than-2-to-c.md).

## Proof

$X$ [is regular Hausdorff](aleph-space-implies-regular-hausdorff.md), [is regular](regular-hausdorff-implies-regular.md), and [is Hausdorff](regular-hausdorff-implies-t2.md). It follows that $X$ [is sober](t2-implies-sober.md), [is T₀](sober-implies-t0.md), and [has a σ-locally finite $k$-network](aleph-space-implies-sigma-locally-finite-k-network.md).

It follows that $X$ [has a σ-locally finite network](sigma-locally-finite-k-network-implies-sigma-locally-finite-network.md), [is k-Menger](strategically-k-menger-implies-k-menger.md), and [is k-Lindelöf](k-menger-implies-k-lindelof.md). It follows that $X$ [is Lindelöf](k-lindelof-implies-lindelof.md), [has a countable network](sigma-locally-finite-network-lindelof-implies-countable-network.md), and [has a separable metrizable compression](regular-t0-countable-network-implies-separable-compression.md).

It follows that $X$ [has cardinality at most $\mathfrak{c}$](separable-compression-implies-cardinality-at-most-c.md). Thus $X$ [has cardinality less than $2^{\mathfrak c}$](at-most-c-implies-less-than-2-to-c.md). $\blacksquare$

## Examples

* [The $\ell^1$ space on $\mathcal{P}(\mathcal{P}(\mathbb{R}))$](../spaces/l1-supercontinuum/index.md) is an $\aleph$-space and does not have cardinality less than $2^{\mathfrak c}$.
* [The circle](../spaces/circle/index.md) is an $\aleph$-space and is strategically k-Menger.
* [He's locally compact dcpo](../spaces/he-dcpo/index.md) does not have cardinality less than $2^{\mathfrak c}$ and is strategically k-Menger.
