---
name: A space that is biconnected and a topological manifold with boundary is strongly locally homogeneous
kind: implication
hypotheses:
- biconnected
- topological-manifold-with-boundary
conclusion: strongly-locally-homogeneous
status: lean
lean: TopologyByExample.ForbiddenTriples.T662
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T662 _ _ inferInstance hn h2)
---
## Statement

If a space $X$ [is biconnected](../properties/biconnected.md) and [is a topological manifold with boundary](../properties/topological-manifold-with-boundary.md), then $X$ [is strongly locally homogeneous](../properties/strongly-locally-homogeneous.md).

## Proof

$X$ [is locally an $n$-dimensional Euclidean half-space](topological-manifold-with-boundary-implies-locally-n-euclidean-half-space.md), [is locally a Euclidean half-space](locally-n-euclidean-half-space-implies-locally-euclidean-half-space.md), and [is weakly locally compact](locally-euclidean-half-space-implies-weakly-locally-compact.md). It follows that $X$ [is Hausdorff](topological-manifold-with-boundary-implies-t2.md) and [has at most one point](weakly-locally-compact-t2-biconnected-implies-subsingleton.md).

Thus $X$ [is strongly locally homogeneous](subsingleton-implies-strongly-locally-homogeneous.md). $\blacksquare$

## Examples

* [The Sierpiński space](../spaces/sierpinski-space/index.md) is biconnected and is not strongly locally homogeneous.
* [The one-point space](../spaces/one-point-space/index.md) is biconnected and is a topological manifold with boundary.
* [The unit interval](../spaces/unit-interval/index.md) is not strongly locally homogeneous and is a topological manifold with boundary.
