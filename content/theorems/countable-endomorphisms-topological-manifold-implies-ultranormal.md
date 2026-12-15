---
name: A space that has countably many continuous self-maps and is a topological manifold is ultranormal
kind: implication
hypotheses:
- countable-endomorphisms
- topological-manifold
conclusion: ultranormal
status: lean
lean: TopologyByExample.ForbiddenTriples.T755
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T755 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [has countably many continuous self-maps](../properties/countable-endomorphisms.md) and [is a topological manifold](../properties/topological-manifold.md), then $X$ [is ultranormal](../properties/ultranormal.md).

## Proof

$X$ [is Hausdorff](topological-manifold-implies-t2.md), [is countable](countable-endomorphisms-implies-countable.md), and [has cardinality less than $\mathfrak{c}$](countable-implies-cardinality-less-than-c.md). It follows that $X$ [is totally path disconnected](t2-cardinality-less-than-c-implies-totally-path-disconnected.md), [is locally $n$-Euclidean](topological-manifold-implies-locally-n-euclidean.md), and [is locally Euclidean](locally-n-euclidean-implies-locally-euclidean.md).

It follows that $X$ [is locally contractible](locally-euclidean-implies-locally-contractible.md), [is locally simply connected](locally-contractible-implies-locally-simply-connected.md), and [is $LC^1$](locally-simply-connected-implies-lc-one.md). It follows that $X$ [is locally path connected](lc-one-implies-locally-path-connected.md), [is discrete](totally-path-disconnected-locally-path-connected-implies-discrete.md), and [is ultrametrizable](discrete-implies-ultrametrizable.md).

Thus $X$ [is ultranormal](ultrametrizable-implies-ultranormal.md). $\blacksquare$

## Examples

* [The one-point space](../spaces/one-point-space/index.md) has countably many continuous self-maps and is a topological manifold.
* [The pseudocircle](../spaces/pseudocircle/index.md) has countably many continuous self-maps and is not ultranormal.
* [The circle](../spaces/circle/index.md) is a topological manifold and is not ultranormal.
