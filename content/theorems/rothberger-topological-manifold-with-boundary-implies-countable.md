---
name: A space that is Rothberger and a topological manifold with boundary is countable
kind: implication
hypotheses:
- rothberger
- topological-manifold-with-boundary
conclusion: countable
status: lean
lean: TopologyByExample.ForbiddenTriples.T848
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T848 _ _ hn h1 h2)
---
## Statement

If a space $X$ [is Rothberger](../properties/rothberger.md) and [is a topological manifold with boundary](../properties/topological-manifold-with-boundary.md), then $X$ [is countable](../properties/countable.md).

## Proof

$X$ [is second countable](topological-manifold-with-boundary-implies-second-countable.md), [is hereditarily Lindelöf](second-countable-implies-hereditarily-lindelof.md), and [satisfies the countable chain condition](hereditarily-lindelof-implies-countable-chain-condition.md). It follows that $X$ [is Hausdorff](topological-manifold-with-boundary-implies-t2.md), [is totally path disconnected](t2-rothberger-implies-totally-path-disconnected.md), and [is locally an $n$-dimensional Euclidean half-space](topological-manifold-with-boundary-implies-locally-n-euclidean-half-space.md).

It follows that $X$ [is locally a Euclidean half-space](locally-n-euclidean-half-space-implies-locally-euclidean-half-space.md), [is locally contractible](locally-euclidean-half-space-implies-locally-contractible.md), and [is locally simply connected](locally-contractible-implies-locally-simply-connected.md). It follows that $X$ [is $LC^1$](locally-simply-connected-implies-lc-one.md), [is locally path connected](lc-one-implies-locally-path-connected.md), and [is discrete](totally-path-disconnected-locally-path-connected-implies-discrete.md).

Thus $X$ [is countable](countable-chain-condition-discrete-implies-countable.md). $\blacksquare$

## Examples

* [The modified Fort space](../spaces/modified-fort/index.md) is not countable and is Rothberger.
* [The unit interval](../spaces/unit-interval/index.md) is not countable and is a topological manifold with boundary.
* [The one-point space](../spaces/one-point-space/index.md) is Rothberger and is a topological manifold with boundary.
