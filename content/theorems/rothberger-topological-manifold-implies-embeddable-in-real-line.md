---
name: A space that is Rothberger and a topological manifold is embeddable in the real line
kind: implication
hypotheses:
- rothberger
- topological-manifold
conclusion: embeddable-in-real-line
status: lean
lean: TopologyByExample.ForbiddenTriples.T347
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T347 _ _ hn h1 h2)
---
## Statement

If a space $X$ [is Rothberger](../properties/rothberger.md) and [is a topological manifold](../properties/topological-manifold.md), then $X$ [is embeddable in the real line](../properties/embeddable-in-real-line.md).

## Proof

$X$ [is second countable](topological-manifold-implies-second-countable.md), [is Hausdorff](topological-manifold-implies-t2.md), and [is totally path disconnected](t2-rothberger-implies-totally-path-disconnected.md). It follows that $X$ [is locally $n$-Euclidean](topological-manifold-implies-locally-n-euclidean.md), [is locally Euclidean](locally-n-euclidean-implies-locally-euclidean.md), and [is locally contractible](locally-euclidean-implies-locally-contractible.md).

It follows that $X$ [is locally simply connected](locally-contractible-implies-locally-simply-connected.md), [is $LC^1$](locally-simply-connected-implies-lc-one.md), and [is locally path connected](lc-one-implies-locally-path-connected.md). It follows that $X$ [is discrete](totally-path-disconnected-locally-path-connected-implies-discrete.md) and [is linearly orderable](discrete-implies-linearly-orderable.md).

Thus $X$ [is embeddable in the real line](second-countable-linearly-orderable-implies-embeddable-in-real-line.md). $\blacksquare$

## Examples

* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is not embeddable in the real line and is Rothberger.
* [The circle](../spaces/circle/index.md) is not embeddable in the real line and is a topological manifold.
* [The one-point space](../spaces/one-point-space/index.md) is Rothberger and is a topological manifold.
