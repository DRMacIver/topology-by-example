---
name: A space that is locally an $n$-dimensional Euclidean half-space and spectral is metrizable
kind: implication
hypotheses:
- locally-n-euclidean-half-space
- spectral
conclusion: metrizable
status: lean
lean: TopologyByExample.ForbiddenTriples.T687
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T687 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [is locally an $n$-dimensional Euclidean half-space](../properties/locally-n-euclidean-half-space.md) and [is spectral](../properties/spectral.md), then $X$ [is metrizable](../properties/metrizable.md).

## Proof

$X$ [is locally a Euclidean half-space](locally-n-euclidean-half-space-implies-locally-euclidean-half-space.md), [is locally metrizable](locally-euclidean-half-space-implies-locally-metrizable.md), and [is first countable](locally-metrizable-implies-first-countable.md). It follows that $X$ [is locally Hausdorff](locally-metrizable-implies-locally-hausdorff.md), [is T₁](locally-hausdorff-implies-t1.md), and [is coherent](spectral-implies-coherent.md).

It follows that $X$ [has a basis of compact open sets](spectral-implies-compact-open-basis.md), [is locally compact](compact-open-basis-implies-locally-compact.md), and [is sober](spectral-implies-sober.md). It follows that $X$ [is well-filtered](sober-implies-well-filtered.md), [is a Baire space](locally-compact-well-filtered-implies-baire.md), and [is Hausdorff](t1-first-countable-coherent-baire-implies-t2.md).

It follows that $X$ [is compact](spectral-implies-compact.md), [is countably compact](compact-implies-countably-compact.md), and [is regular](first-countable-t2-countably-compact-implies-regular.md). It follows that $X$ [is locally contractible](locally-euclidean-half-space-implies-locally-contractible.md), [is locally simply connected](locally-contractible-implies-locally-simply-connected.md), and [is $LC^1$](locally-simply-connected-implies-lc-one.md).

It follows that $X$ [is locally path connected](lc-one-implies-locally-path-connected.md), [is locally connected](locally-path-connected-implies-locally-connected.md), and [is KC](first-countable-t1-well-filtered-coherent-implies-kc.md). It follows that $X$ [is zero-dimensional](kc-compact-open-basis-implies-zero-dimensional.md), [is σ-compact](compact-implies-sigma-compact.md), and [is Lindelöf](sigma-compact-implies-lindelof.md).

It follows that $X$ [is second countable](locally-connected-zero-dimensional-lindelof-implies-second-countable.md). Thus $X$ [is metrizable](regular-t2-second-countable-implies-metrizable.md). $\blacksquare$

## Examples

* [The long ray](../spaces/long-ray/index.md) is locally an $n$-dimensional Euclidean half-space and is not metrizable.
* [The one-point space](../spaces/one-point-space/index.md) is locally an $n$-dimensional Euclidean half-space and is spectral.
* [The Sierpiński space](../spaces/sierpinski-space/index.md) is not metrizable and is spectral.
