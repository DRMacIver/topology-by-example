---
name: A space that has a dispersion point and is a topological manifold with boundary is pseudocompact
kind: implication
hypotheses:
- ~dispersion-free
- topological-manifold-with-boundary
conclusion: pseudocompact
status: lean
lean: TopologyByExample.ForbiddenTriples.T842
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T842 _ _ h1 hn h2)
---
## Statement

If a space $X$ [has a dispersion point](../properties/dispersion-free.md) and [is a topological manifold with boundary](../properties/topological-manifold-with-boundary.md), then $X$ [is pseudocompact](../properties/pseudocompact.md).

## Proof

$X$ [is locally an $n$-dimensional Euclidean half-space](topological-manifold-with-boundary-implies-locally-n-euclidean-half-space.md), [is locally a Euclidean half-space](locally-n-euclidean-half-space-implies-locally-euclidean-half-space.md), and [is weakly locally compact](locally-euclidean-half-space-implies-weakly-locally-compact.md). It follows that $X$ [is Hausdorff](topological-manifold-with-boundary-implies-t2.md), [has a dispersion point](not-has-dispersion-point-implies-dispersion-free.md), and [is biconnected](dispersion-point-implies-biconnected.md).

It follows that $X$ [has at most one point](weakly-locally-compact-t2-biconnected-implies-subsingleton.md). By the [classification](subsingleton-characterisation.md), $X$ is homeomorphic to the [empty space](../spaces/empty-space/index.md) or the [one-point space](../spaces/one-point-space/index.md), so it is pseudocompact. $\blacksquare$

## Examples

* [The Erdős star](../spaces/erdos-star/index.md) has a dispersion point and is not pseudocompact.
* [The one-point space](../spaces/one-point-space/index.md) has a dispersion point and is a topological manifold with boundary.
* [The closed upper half-plane](../spaces/closed-half-plane/index.md) is not pseudocompact and is a topological manifold with boundary.
