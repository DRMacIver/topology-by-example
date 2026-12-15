---
name: A space that is ω-Rothberger and a topological manifold has the Scott topology
kind: implication
hypotheses:
- omega-rothberger
- topological-manifold
conclusion: scott
status: lean
lean: TopologyByExample.ForbiddenTriples.T608
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T608 _ _ h1 hn h2)
---
## Statement

If a space $X$ [is ω-Rothberger](../properties/omega-rothberger.md) and [is a topological manifold](../properties/topological-manifold.md), then $X$ [has the Scott topology](../properties/scott.md).

## Proof

$X$ [is second countable](topological-manifold-implies-second-countable.md), [is hereditarily Lindelöf](second-countable-implies-hereditarily-lindelof.md), and [satisfies the countable chain condition](hereditarily-lindelof-implies-countable-chain-condition.md). It follows that $X$ [is Hausdorff](topological-manifold-implies-t2.md), [is Rothberger](omega-rothberger-implies-rothberger.md), and [is totally path disconnected](t2-rothberger-implies-totally-path-disconnected.md).

It follows that $X$ [is locally $n$-Euclidean](topological-manifold-implies-locally-n-euclidean.md), [is locally Euclidean](locally-n-euclidean-implies-locally-euclidean.md), and [is locally contractible](locally-euclidean-implies-locally-contractible.md). It follows that $X$ [is locally simply connected](locally-contractible-implies-locally-simply-connected.md), [is $LC^1$](locally-simply-connected-implies-lc-one.md), and [is locally path connected](lc-one-implies-locally-path-connected.md).

It follows that $X$ [is discrete](totally-path-disconnected-locally-path-connected-implies-discrete.md), [is countable](countable-chain-condition-discrete-implies-countable.md), and [is a P-space](discrete-implies-p-space.md). It follows that $X$ [is Alexandrov](countable-p-space-implies-alexandrov.md), [is a $B$-space](alexandrov-implies-b-space.md), and [is a $C$-space](b-space-implies-c-space.md).

It follows that $X$ [is T₁](t2-implies-t1.md) and [is a $d$-space](t1-implies-d-space.md). Thus $X$ [has the Scott topology](c-space-d-space-implies-scott.md). $\blacksquare$

## Examples

* [The space of rational numbers](../spaces/rationals/index.md) is ω-Rothberger and does not have the Scott topology.
* [The one-point space](../spaces/one-point-space/index.md) is ω-Rothberger and is a topological manifold.
* [The circle](../spaces/circle/index.md) does not have the Scott topology and is a topological manifold.
