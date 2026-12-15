---
name: A space that is a $k_{\omega,3}$-space and has a σ-locally finite network does not have cardinality equal to $2^{\mathfrak c}$
kind: implication
hypotheses:
- k-omega-3-space
- sigma-locally-finite-network
conclusion: ~cardinality-2-to-c
status: lean
lean: TopologyByExample.ForbiddenTriples.T610
lean_proof: (fun hn ↦ @TopologyByExample.ForbiddenTriples.T610 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is a $k_{\omega,3}$-space](../properties/k-omega-3-space.md) and [has a σ-locally finite network](../properties/sigma-locally-finite-network.md), then $X$ [does not have cardinality equal to $2^{\mathfrak c}$](../properties/cardinality-2-to-c.md).

## Proof

$X$ [is a $k_{\omega,1}$-space](k-omega-3-space-implies-k-omega-1-space.md), [is $k_1$-Hausdorff](k-omega-3-space-implies-k1-hausdorff.md), and [is $k_2$-Hausdorff](k1-hausdorff-implies-k2-hausdorff.md). It follows that $X$ [has unique sequential limits](k2-hausdorff-implies-unique-sequential-limits.md), [is T₁](unique-sequential-limits-implies-t1.md), and [is hemicompact](k-omega-1-space-t1-implies-hemicompact.md).

It follows that $X$ [is σ-compact](hemicompact-implies-sigma-compact.md), [is Lindelöf](sigma-compact-implies-lindelof.md), and [has a countable network](sigma-locally-finite-network-lindelof-implies-countable-network.md). It follows that $X$ [is T₀](t1-implies-t0.md), [has cardinality at most $\mathfrak{c}$](countable-network-t0-implies-cardinality-at-most-c.md), and [has cardinality less than $2^{\mathfrak c}$](at-most-c-implies-less-than-2-to-c.md).

Thus $X$ [does not have cardinality equal to $2^{\mathfrak c}$](cardinality-2-to-c-implies-not-cardinality-less-than-2-to-c.md). $\blacksquare$

## Examples

* [The continuum cube](../spaces/continuum-cube/index.md) has cardinality equal to $2^{\mathfrak c}$ and is a $k_{\omega,3}$-space.
* [The strong ultrafilter topology](../spaces/strong-ultrafilter/index.md) has cardinality equal to $2^{\mathfrak c}$ and has a σ-locally finite network.
* [The circle](../spaces/circle/index.md) is a $k_{\omega,3}$-space and has a σ-locally finite network.
