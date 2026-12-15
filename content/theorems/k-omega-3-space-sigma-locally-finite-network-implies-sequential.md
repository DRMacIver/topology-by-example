---
name: A space that is a $k_{\omega,3}$-space and has a σ-locally finite network is sequential
kind: implication
hypotheses:
- k-omega-3-space
- sigma-locally-finite-network
conclusion: sequential
status: lean
lean: TopologyByExample.ForbiddenTriples.T290
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T290 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [is a $k_{\omega,3}$-space](../properties/k-omega-3-space.md) and [has a σ-locally finite network](../properties/sigma-locally-finite-network.md), then $X$ [is sequential](../properties/sequential.md).

## Proof

$X$ [is a $k_{\omega,1}$-space](k-omega-3-space-implies-k-omega-1-space.md), [is a $k_1$-space](k-omega-1-space-implies-k1-space.md), and [is normal Hausdorff](k-omega-3-space-implies-normal-hausdorff.md). It follows that $X$ [is Hausdorff](normal-hausdorff-implies-t2.md), [is T₁](t2-implies-t1.md), and [is normal](normal-hausdorff-implies-normal.md).

It follows that $X$ [is pseudonormal](normal-implies-pseudonormal.md), [is regular](t1-pseudonormal-implies-regular.md), and [is sober](t2-implies-sober.md). It follows that $X$ [is T₀](sober-implies-t0.md), [is hemicompact](k-omega-1-space-t1-implies-hemicompact.md), and [is σ-compact](hemicompact-implies-sigma-compact.md).

It follows that $X$ [is Lindelöf](sigma-compact-implies-lindelof.md), [has a countable network](sigma-locally-finite-network-lindelof-implies-countable-network.md), and [has a separable metrizable compression](regular-t0-countable-network-implies-separable-compression.md). It follows that $X$ [is submetrizable](separable-compression-implies-submetrizable.md).

Thus $X$ [is sequential](k1-space-submetrizable-implies-sequential.md). $\blacksquare$

## Examples

* [The long circle](../spaces/long-circle/index.md) is a $k_{\omega,3}$-space and is not sequential.
* [The circle](../spaces/circle/index.md) is a $k_{\omega,3}$-space and has a σ-locally finite network.
* [Appert space](../spaces/appert-space/index.md) is not sequential and has a σ-locally finite network.
