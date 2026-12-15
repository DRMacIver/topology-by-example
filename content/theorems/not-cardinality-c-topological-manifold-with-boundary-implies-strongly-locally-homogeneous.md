---
name: A space that does not have cardinality equal to $\mathfrak{c}$ and is a topological manifold with boundary is strongly locally homogeneous
kind: implication
hypotheses:
- ~cardinality-c
- topological-manifold-with-boundary
conclusion: strongly-locally-homogeneous
status: lean
lean: TopologyByExample.ForbiddenTriples.T002
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T002 _ _ h1 hn h2)
---
## Statement

If a space $X$ [does not have cardinality equal to $\mathfrak{c}$](../properties/cardinality-c.md) and [is a topological manifold with boundary](../properties/topological-manifold-with-boundary.md), then $X$ [is strongly locally homogeneous](../properties/strongly-locally-homogeneous.md).

## Proof

$X$ [is Hausdorff](topological-manifold-with-boundary-implies-t2.md), [is second countable](topological-manifold-with-boundary-implies-second-countable.md), and [is first countable](second-countable-implies-first-countable.md). It follows that $X$ [is Lindelöf](second-countable-implies-lindelof.md), [has cardinality at most $\mathfrak{c}$](first-countable-lindelof-cardinality.md), and [has cardinality less than $\mathfrak{c}$](cardinality-at-most-c-not-less-implies-cardinality-c.md).

It follows that $X$ [is totally path disconnected](t2-cardinality-less-than-c-implies-totally-path-disconnected.md), [is locally an $n$-dimensional Euclidean half-space](topological-manifold-with-boundary-implies-locally-n-euclidean-half-space.md), and [is locally a Euclidean half-space](locally-n-euclidean-half-space-implies-locally-euclidean-half-space.md). It follows that $X$ [is locally contractible](locally-euclidean-half-space-implies-locally-contractible.md), [is locally simply connected](locally-contractible-implies-locally-simply-connected.md), and [is $LC^1$](locally-simply-connected-implies-lc-one.md).

It follows that $X$ [is locally path connected](lc-one-implies-locally-path-connected.md) and [is discrete](totally-path-disconnected-locally-path-connected-implies-discrete.md). Thus $X$ [is strongly locally homogeneous](discrete-implies-slh.md). $\blacksquare$

## Examples

* [The Sierpiński space](../spaces/sierpinski-space/index.md) does not have cardinality equal to $\mathfrak{c}$ and is not strongly locally homogeneous.
* [The one-point space](../spaces/one-point-space/index.md) does not have cardinality equal to $\mathfrak{c}$ and is a topological manifold with boundary.
* [The unit interval](../spaces/unit-interval/index.md) is not strongly locally homogeneous and is a topological manifold with boundary.
