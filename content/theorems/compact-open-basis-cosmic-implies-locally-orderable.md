---
name: A space that has a basis of compact open sets and is cosmic is locally orderable
kind: implication
hypotheses:
- compact-open-basis
- cosmic
conclusion: locally-orderable
status: lean
lean: TopologyByExample.ForbiddenTriples.T300
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T300 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [has a basis of compact open sets](../properties/compact-open-basis.md) and [is cosmic](../properties/cosmic.md), then $X$ [is locally orderable](../properties/locally-orderable.md).

## Proof

$X$ [is regular Hausdorff](cosmic-implies-regular-hausdorff.md), [is regular](regular-hausdorff-implies-regular.md), and [is zero-dimensional](compact-open-basis-regular-implies-zero-dimensional.md). It follows that $X$ [is locally compact](compact-open-basis-implies-locally-compact.md), [is weakly locally compact](locally-compact-implies-weakly-locally-compact.md), and [is Hausdorff](regular-hausdorff-implies-t2.md).

It follows that $X$ [is Čech complete](weakly-locally-compact-t2-implies-cech-complete.md), [has a countable network](cosmic-implies-countable-network.md), and [is hereditarily Lindelöf](countable-network-implies-hereditarily-lindelof.md). It follows that $X$ [is Lindelöf](hereditarily-lindelof-implies-lindelof.md), [is paracompact](regular-lindelof-implies-paracompact.md), and [is sober](t2-implies-sober.md).

It follows that $X$ [is T₀](sober-implies-t0.md), [has a separable metrizable compression](regular-t0-countable-network-implies-separable-compression.md), and [is submetrizable](separable-compression-implies-submetrizable.md). It follows that $X$ [is metrizable](cech-complete-paracompact-submetrizable-implies-metrizable.md), [is hereditarily separable](countable-network-implies-hereditarily-separable.md), and [is separable](hereditarily-separable-implies-separable.md).

It follows that $X$ [is second countable](separable-metrizable-implies-second-countable.md), [is T₁](t2-implies-t1.md), and [is linearly orderable](zero-dimensional-second-countable-t1-implies-linearly-orderable.md). Thus $X$ [is locally orderable](linearly-orderable-implies-locally-orderable.md). $\blacksquare$

## Examples

* [The Cantor set](../spaces/cantor-set/index.md) has a basis of compact open sets and is cosmic.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) has a basis of compact open sets and is not locally orderable.
* [The Euclidean plane](../spaces/plane/index.md) is cosmic and is not locally orderable.
