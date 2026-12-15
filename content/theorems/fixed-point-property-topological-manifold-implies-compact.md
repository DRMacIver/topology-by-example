---
name: A space that has the fixed-point property and is a topological manifold is compact
kind: implication
hypotheses:
- fixed-point-property
- topological-manifold
conclusion: compact
status: lean
lean: TopologyByExample.ForbiddenTriples.T685
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T685 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [has the fixed-point property](../properties/fixed-point-property.md) and [is a topological manifold](../properties/topological-manifold.md), then $X$ [is compact](../properties/compact.md).

## Proof

$X$ [is Hausdorff](topological-manifold-implies-t2.md), [is locally $n$-Euclidean](topological-manifold-implies-locally-n-euclidean.md), and [is locally Euclidean](locally-n-euclidean-implies-locally-euclidean.md). It follows that $X$ [is weakly locally compact](locally-euclidean-implies-weakly-locally-compact.md), [is regular](t2-weakly-locally-compact-implies-regular.md), and [is T₀](fixed-point-property-implies-t0.md).

It follows that $X$ [is second countable](topological-manifold-implies-second-countable.md), [has a σ-locally finite base](second-countable-implies-sigma-locally-finite-base.md), and [is metrizable](regular-t0-sigma-locally-finite-base-implies-metrizable.md). It follows that $X$ [is completely metrizable](metrizable-weakly-locally-compact-implies-completely-metrizable.md), [is separable](second-countable-implies-separable.md), and [is locally compact](regular-weakly-locally-compact-implies-locally-compact.md).

It follows that $X$ [is locally contractible](locally-euclidean-implies-locally-contractible.md), [is locally simply connected](locally-contractible-implies-locally-simply-connected.md), and [is $LC^1$](locally-simply-connected-implies-lc-one.md). It follows that $X$ [is locally path connected](lc-one-implies-locally-path-connected.md) and [is locally connected](locally-path-connected-implies-locally-connected.md).

Thus $X$ [is compact](polish-locally-compact-locally-connected-noncompact-implies-not-fpp.md). $\blacksquare$

## Examples

* [The long ray](../spaces/long-ray/index.md) is not compact and has the fixed-point property.
* [The real line](../spaces/real-line/index.md) is not compact and is a topological manifold.
* [The one-point space](../spaces/one-point-space/index.md) has the fixed-point property and is a topological manifold.
