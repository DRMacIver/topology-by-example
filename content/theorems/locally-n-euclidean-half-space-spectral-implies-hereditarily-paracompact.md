---
name: A space that is locally an $n$-dimensional Euclidean half-space and spectral is hereditarily paracompact
kind: implication
hypotheses:
- locally-n-euclidean-half-space
- spectral
conclusion: hereditarily-paracompact
status: lean
lean: TopologyByExample.ForbiddenTriples.T688
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T688 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is locally an $n$-dimensional Euclidean half-space](../properties/locally-n-euclidean-half-space.md) and [is spectral](../properties/spectral.md), then $X$ [is hereditarily paracompact](../properties/hereditarily-paracompact.md).

## Proof

$X$ [is compact](spectral-implies-compact.md), [is paracompact](compact-implies-paracompact.md), and [is locally a Euclidean half-space](locally-n-euclidean-half-space-implies-locally-euclidean-half-space.md). It follows that $X$ [is locally contractible](locally-euclidean-half-space-implies-locally-contractible.md), [is locally simply connected](locally-contractible-implies-locally-simply-connected.md), and [is $LC^1$](locally-simply-connected-implies-lc-one.md).

It follows that $X$ [is locally path connected](lc-one-implies-locally-path-connected.md), [is locally connected](locally-path-connected-implies-locally-connected.md), and [is locally metrizable](locally-euclidean-half-space-implies-locally-metrizable.md). It follows that $X$ [is locally Hausdorff](locally-metrizable-implies-locally-hausdorff.md), [is T₁](locally-hausdorff-implies-t1.md), and [is sober](spectral-implies-sober.md).

It follows that $X$ [is well-filtered](sober-implies-well-filtered.md), [is coherent](spectral-implies-coherent.md), and [is first countable](locally-metrizable-implies-first-countable.md). It follows that $X$ [is KC](first-countable-t1-well-filtered-coherent-implies-kc.md), [has a basis of compact open sets](spectral-implies-compact-open-basis.md), and [is zero-dimensional](kc-compact-open-basis-implies-zero-dimensional.md).

It follows that $X$ [is perfectly normal](locally-connected-zero-dimensional-implies-perfectly-normal.md). Thus $X$ [is hereditarily paracompact](paracompact-perfectly-normal-implies-hereditarily-paracompact.md). $\blacksquare$

## Examples

* [The long ray](../spaces/long-ray/index.md) is not hereditarily paracompact and is locally an $n$-dimensional Euclidean half-space.
* [The Scott topology on the power set of ℕ](../spaces/power-nat-scott/index.md) is not hereditarily paracompact and is spectral.
* [The one-point space](../spaces/one-point-space/index.md) is locally an $n$-dimensional Euclidean half-space and is spectral.
