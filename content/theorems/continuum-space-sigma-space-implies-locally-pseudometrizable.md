---
name: A space that is a continuum and a σ-space is locally pseudometrizable
kind: implication
hypotheses:
- continuum-space
- sigma-space
conclusion: locally-pseudometrizable
status: lean
lean: TopologyByExample.ForbiddenTriples.T147
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T147 _ _ h1 hn h2)
---
## Statement

If a space $X$ [is a continuum](../properties/continuum-space.md) and [is a σ-space](../properties/sigma-space.md), then $X$ [is locally pseudometrizable](../properties/locally-pseudometrizable.md).

## Proof

$X$ [is compact](continuum-space-implies-compact.md), [is weakly locally compact](compact-implies-weakly-locally-compact.md), and [is Hausdorff](continuum-space-implies-t2.md). It follows that $X$ [is Čech complete](weakly-locally-compact-t2-implies-cech-complete.md), [is paracompact](compact-implies-paracompact.md), and [is regular](t2-weakly-locally-compact-implies-regular.md).

It follows that $X$ [is sober](t2-implies-sober.md), [is T₀](sober-implies-t0.md), and [is countably compact](compact-implies-countably-compact.md). It follows that $X$ [has a σ-locally finite network](sigma-space-implies-sigma-locally-finite-network.md), [has a countable network](countably-compact-sigma-locally-finite-network-implies-countable-network.md), and [has a separable metrizable compression](regular-t0-countable-network-implies-separable-compression.md).

It follows that $X$ [is submetrizable](separable-compression-implies-submetrizable.md), [is metrizable](cech-complete-paracompact-submetrizable-implies-metrizable.md), and [is locally metrizable](metrizable-implies-locally-metrizable.md). Thus $X$ [is locally pseudometrizable](locally-metrizable-implies-locally-pseudometrizable.md). $\blacksquare$

## Examples

* [Helly space](../spaces/helly-space/index.md) is a continuum and is not locally pseudometrizable.
* [The circle](../spaces/circle/index.md) is a continuum and is a σ-space.
* [Arens space](../spaces/arens-space/index.md) is not locally pseudometrizable and is a σ-space.
