---
name: A space that is Rothberger and a topological manifold has cardinality less than $\mathfrak{c}$
kind: implication
hypotheses:
- rothberger
- topological-manifold
conclusion: cardinality-less-than-c
status: lean
lean: TopologyByExample.ForbiddenTriples.T140
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T140 _ _ hn h1 h2)
---
## Statement

If a space $X$ [is Rothberger](../properties/rothberger.md) and [is a topological manifold](../properties/topological-manifold.md), then $X$ [has cardinality less than $\mathfrak{c}$](../properties/cardinality-less-than-c.md).

## Proof

$X$ [is second countable](topological-manifold-implies-second-countable.md), [is hereditarily Lindelöf](second-countable-implies-hereditarily-lindelof.md), and [satisfies the countable chain condition](hereditarily-lindelof-implies-countable-chain-condition.md). It follows that $X$ [is Hausdorff](topological-manifold-implies-t2.md), [is totally path disconnected](t2-rothberger-implies-totally-path-disconnected.md), and [is locally $n$-Euclidean](topological-manifold-implies-locally-n-euclidean.md).

It follows that $X$ [is locally Euclidean](locally-n-euclidean-implies-locally-euclidean.md), [is locally contractible](locally-euclidean-implies-locally-contractible.md), and [is locally simply connected](locally-contractible-implies-locally-simply-connected.md). It follows that $X$ [is $LC^1$](locally-simply-connected-implies-lc-one.md), [is locally path connected](lc-one-implies-locally-path-connected.md), and [is discrete](totally-path-disconnected-locally-path-connected-implies-discrete.md).

It follows that $X$ [is countable](countable-chain-condition-discrete-implies-countable.md). Thus $X$ [has cardinality less than $\mathfrak{c}$](countable-implies-cardinality-less-than-c.md). $\blacksquare$

## Examples

* [The modified Fort space](../spaces/modified-fort/index.md) does not have cardinality less than $\mathfrak{c}$ and is Rothberger.
* [The circle](../spaces/circle/index.md) does not have cardinality less than $\mathfrak{c}$ and is a topological manifold.
* [The one-point space](../spaces/one-point-space/index.md) is Rothberger and is a topological manifold.
