---
name: A space that has the fixed-point property and is a topological manifold with boundary is pseudocompact
kind: implication
hypotheses:
- fixed-point-property
- topological-manifold-with-boundary
conclusion: pseudocompact
status: lean
lean: TopologyByExample.ForbiddenTriples.T843
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T843 _ _ inferInstance hn h2)
---
## Statement

If a space $X$ [has the fixed-point property](../properties/fixed-point-property.md) and [is a topological manifold with boundary](../properties/topological-manifold-with-boundary.md), then $X$ [is pseudocompact](../properties/pseudocompact.md).

## Proof

$X$ [is Hausdorff](topological-manifold-with-boundary-implies-t2.md), [is locally an $n$-dimensional Euclidean half-space](topological-manifold-with-boundary-implies-locally-n-euclidean-half-space.md), and [is locally a Euclidean half-space](locally-n-euclidean-half-space-implies-locally-euclidean-half-space.md). It follows that $X$ [is weakly locally compact](locally-euclidean-half-space-implies-weakly-locally-compact.md), [is regular](t2-weakly-locally-compact-implies-regular.md), and [is T₀](fixed-point-property-implies-t0.md).

It follows that $X$ [is second countable](topological-manifold-with-boundary-implies-second-countable.md), [has a σ-locally finite base](second-countable-implies-sigma-locally-finite-base.md), and [is metrizable](regular-t0-sigma-locally-finite-base-implies-metrizable.md). It follows that $X$ [is completely metrizable](metrizable-weakly-locally-compact-implies-completely-metrizable.md), [is separable](second-countable-implies-separable.md), and [is locally compact](regular-weakly-locally-compact-implies-locally-compact.md).

It follows that $X$ [is locally contractible](locally-euclidean-half-space-implies-locally-contractible.md), [is locally simply connected](locally-contractible-implies-locally-simply-connected.md), and [is $LC^1$](locally-simply-connected-implies-lc-one.md). It follows that $X$ [is locally path connected](lc-one-implies-locally-path-connected.md), [is locally connected](locally-path-connected-implies-locally-connected.md), and [is compact](polish-locally-compact-locally-connected-noncompact-implies-not-fpp.md).

It follows that $X$ [is countably compact](compact-implies-countably-compact.md). Thus $X$ [is pseudocompact](countably-compact-implies-pseudocompact.md). $\blacksquare$

## Examples

* [The Erdős star](../spaces/erdos-star/index.md) has the fixed-point property and is not pseudocompact.
* [The unit interval](../spaces/unit-interval/index.md) has the fixed-point property and is a topological manifold with boundary.
* [The closed upper half-plane](../spaces/closed-half-plane/index.md) is not pseudocompact and is a topological manifold with boundary.
