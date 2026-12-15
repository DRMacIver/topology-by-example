---
name: A space that is a topological manifold and ultrametrizable has the Scott topology
kind: implication
hypotheses:
- topological-manifold
- ultrametrizable
conclusion: scott
status: lean
lean: TopologyByExample.ForbiddenTriples.T452
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T452 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is a topological manifold](../properties/topological-manifold.md) and [is ultrametrizable](../properties/ultrametrizable.md), then $X$ [has the Scott topology](../properties/scott.md).

## Proof

$X$ [is locally $n$-Euclidean](topological-manifold-implies-locally-n-euclidean.md), [is locally Euclidean](locally-n-euclidean-implies-locally-euclidean.md), and [is locally contractible](locally-euclidean-implies-locally-contractible.md). It follows that $X$ [is locally simply connected](locally-contractible-implies-locally-simply-connected.md), [is $LC^1$](locally-simply-connected-implies-lc-one.md), and [is locally path connected](lc-one-implies-locally-path-connected.md).

It follows that $X$ [is locally connected](locally-path-connected-implies-locally-connected.md), [is metrizable](ultrametrizable-implies-metrizable.md), and [is regular](metrizable-implies-regular.md). It follows that $X$ [is weakly locally compact](locally-euclidean-implies-weakly-locally-compact.md), [is completely regular](regular-weakly-locally-compact-implies-completely-regular.md), and [is ultranormal](ultrametrizable-implies-ultranormal.md).

It follows that $X$ [is strongly zero-dimensional](ultranormal-implies-strongly-zero-dimensional.md), [is zero-dimensional](completely-regular-strongly-zero-dimensional-implies-zero-dimensional.md), and [is Alexandrov](locally-connected-zero-dimensional-implies-alexandrov.md). It follows that $X$ [is a $B$-space](alexandrov-implies-b-space.md), [is a $C$-space](b-space-implies-c-space.md), and [is Hausdorff](topological-manifold-implies-t2.md).

It follows that $X$ [is T₁](t2-implies-t1.md) and [is a $d$-space](t1-implies-d-space.md). Thus $X$ [has the Scott topology](c-space-d-space-implies-scott.md). $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) does not have the Scott topology and is a topological manifold.
* [The Cantor set](../spaces/cantor-set/index.md) does not have the Scott topology and is ultrametrizable.
* [The one-point space](../spaces/one-point-space/index.md) is a topological manifold and is ultrametrizable.
