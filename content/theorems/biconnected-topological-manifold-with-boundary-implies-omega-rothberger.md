---
name: A space that is biconnected and a topological manifold with boundary is ω-Rothberger
kind: implication
hypotheses:
- biconnected
- topological-manifold-with-boundary
conclusion: omega-rothberger
status: lean
lean: TopologyByExample.ForbiddenTriples.T709
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T709 _ _ inferInstance hn h2)
---
## Statement

If a space $X$ [is biconnected](../properties/biconnected.md) and [is a topological manifold with boundary](../properties/topological-manifold-with-boundary.md), then $X$ [is ω-Rothberger](../properties/omega-rothberger.md).

## Proof

$X$ [is locally an $n$-dimensional Euclidean half-space](topological-manifold-with-boundary-implies-locally-n-euclidean-half-space.md), [is locally a Euclidean half-space](locally-n-euclidean-half-space-implies-locally-euclidean-half-space.md), and [is weakly locally compact](locally-euclidean-half-space-implies-weakly-locally-compact.md). It follows that $X$ [is Hausdorff](topological-manifold-with-boundary-implies-t2.md) and [has at most one point](weakly-locally-compact-t2-biconnected-implies-subsingleton.md).

By the [classification](subsingleton-characterisation.md), $X$ is homeomorphic to the [empty space](../spaces/empty-space/index.md) or the [one-point space](../spaces/one-point-space/index.md), so it is countable. Thus $X$ [is ω-Rothberger](countable-implies-omega-rothberger.md). $\blacksquare$

## Examples

* [The Erdős star](../spaces/erdos-star/index.md) is biconnected and is not ω-Rothberger.
* [The one-point space](../spaces/one-point-space/index.md) is biconnected and is a topological manifold with boundary.
* [The real line](../spaces/real-line/index.md) is not ω-Rothberger and is a topological manifold with boundary.
