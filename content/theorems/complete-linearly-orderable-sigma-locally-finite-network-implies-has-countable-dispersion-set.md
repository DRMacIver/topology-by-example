---
name: A space that is completely linearly orderable and has a σ-locally finite network has a countable dispersion set
kind: implication
hypotheses:
- complete-linearly-orderable
- sigma-locally-finite-network
conclusion: has-countable-dispersion-set
status: lean
lean: TopologyByExample.ForbiddenTriples.T124
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T124 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [is completely linearly orderable](../properties/complete-linearly-orderable.md) and [has a σ-locally finite network](../properties/sigma-locally-finite-network.md), then $X$ [has a countable dispersion set](../properties/has-countable-dispersion-set.md).

## Proof

$X$ [is compact](complete-linearly-orderable-implies-compact.md), [is weakly locally compact](compact-implies-weakly-locally-compact.md), and [is linearly orderable](complete-linearly-orderable-implies-linearly-orderable.md). It follows that $X$ [is Hausdorff](linearly-orderable-implies-t2.md), [is Čech complete](weakly-locally-compact-t2-implies-cech-complete.md), and [is paracompact](compact-implies-paracompact.md).

It follows that $X$ [is regular](t2-weakly-locally-compact-implies-regular.md), [is sober](t2-implies-sober.md), and [is T₀](sober-implies-t0.md). It follows that $X$ [is countably compact](compact-implies-countably-compact.md), [has a countable network](countably-compact-sigma-locally-finite-network-implies-countable-network.md), and [has a separable metrizable compression](regular-t0-countable-network-implies-separable-compression.md).

It follows that $X$ [is submetrizable](separable-compression-implies-submetrizable.md), [is metrizable](cech-complete-paracompact-submetrizable-implies-metrizable.md), and [is hereditarily separable](countable-network-implies-hereditarily-separable.md). It follows that $X$ [is separable](hereditarily-separable-implies-separable.md), [is second countable](separable-metrizable-implies-second-countable.md), and [is embeddable in the real line](second-countable-linearly-orderable-implies-embeddable-in-real-line.md).

Thus $X$ [has a countable dispersion set](embeddable-in-real-line-implies-has-countable-dispersion-set.md). $\blacksquare$

## Examples

* [The closed long ray](../spaces/closed-long-ray/index.md) is completely linearly orderable and has no countable dispersion set.
* [The Cantor set](../spaces/cantor-set/index.md) is completely linearly orderable and has a σ-locally finite network.
* [The Euclidean plane](../spaces/plane/index.md) has no countable dispersion set and has a σ-locally finite network.
