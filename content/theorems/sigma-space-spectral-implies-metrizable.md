---
name: A space that is a σ-space and spectral is metrizable
kind: implication
hypotheses:
- sigma-space
- spectral
conclusion: metrizable
status: lean
lean: TopologyByExample.ForbiddenTriples.T023
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T023 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is a σ-space](../properties/sigma-space.md) and [is spectral](../properties/spectral.md), then $X$ [is metrizable](../properties/metrizable.md).

## Proof

$X$ [is compact](spectral-implies-compact.md), [is weakly locally compact](compact-implies-weakly-locally-compact.md), and [is regular Hausdorff](sigma-space-implies-regular-hausdorff.md). It follows that $X$ [is Hausdorff](regular-hausdorff-implies-t2.md), [is Čech complete](weakly-locally-compact-t2-implies-cech-complete.md), and [is paracompact](compact-implies-paracompact.md).

It follows that $X$ [is regular](regular-hausdorff-implies-regular.md), [is sober](spectral-implies-sober.md), and [is T₀](sober-implies-t0.md). It follows that $X$ [is countably compact](compact-implies-countably-compact.md), [has a σ-locally finite network](sigma-space-implies-sigma-locally-finite-network.md), and [has a countable network](countably-compact-sigma-locally-finite-network-implies-countable-network.md).

It follows that $X$ [has a separable metrizable compression](regular-t0-countable-network-implies-separable-compression.md) and [is submetrizable](separable-compression-implies-submetrizable.md). Thus $X$ [is metrizable](cech-complete-paracompact-submetrizable-implies-metrizable.md). $\blacksquare$

## Examples

* [Arens space](../spaces/arens-space/index.md) is not metrizable and is a σ-space.
* [The Sierpiński space](../spaces/sierpinski-space/index.md) is not metrizable and is spectral.
* [The Cantor set](../spaces/cantor-set/index.md) is a σ-space and is spectral.
