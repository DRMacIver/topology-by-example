---
name: A space that is locally $n$-Euclidean and spectral has finitely many open sets
kind: implication
hypotheses:
- locally-n-euclidean
- spectral
conclusion: finitely-many-open-sets
status: lean
lean: TopologyByExample.ForbiddenTriples.T554
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T554 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is locally $n$-Euclidean](../properties/locally-n-euclidean.md) and [is spectral](../properties/spectral.md), then $X$ [has finitely many open sets](../properties/finitely-many-open-sets.md).

## Proof

$X$ [is locally Euclidean](locally-n-euclidean-implies-locally-euclidean.md), [is locally contractible](locally-euclidean-implies-locally-contractible.md), and [is locally simply connected](locally-contractible-implies-locally-simply-connected.md). It follows that $X$ [is $LC^1$](locally-simply-connected-implies-lc-one.md), [is locally path connected](lc-one-implies-locally-path-connected.md), and [is locally connected](locally-path-connected-implies-locally-connected.md).

It follows that $X$ [is locally metrizable](locally-euclidean-implies-locally-metrizable.md), [is locally Hausdorff](locally-metrizable-implies-locally-hausdorff.md), and [is T₁](locally-hausdorff-implies-t1.md). It follows that $X$ [is sober](spectral-implies-sober.md), [is well-filtered](sober-implies-well-filtered.md), and [is coherent](spectral-implies-coherent.md).

It follows that $X$ [is first countable](locally-metrizable-implies-first-countable.md), [is KC](first-countable-t1-well-filtered-coherent-implies-kc.md), and [has a basis of compact open sets](spectral-implies-compact-open-basis.md). It follows that $X$ [is zero-dimensional](kc-compact-open-basis-implies-zero-dimensional.md), [is Alexandrov](locally-connected-zero-dimensional-implies-alexandrov.md), and [is a P-space](alexandrov-implies-p-space.md).

It follows that $X$ [is compact](spectral-implies-compact.md), [is countably compact](compact-implies-countably-compact.md), and [is finite](p-space-countably-compact-finite.md). Thus $X$ [has finitely many open sets](finite-implies-finitely-many-open-sets.md). $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) does not have finitely many open sets and is locally $n$-Euclidean.
* [The Cantor set](../spaces/cantor-set/index.md) does not have finitely many open sets and is spectral.
* [The one-point space](../spaces/one-point-space/index.md) is locally $n$-Euclidean and is spectral.
