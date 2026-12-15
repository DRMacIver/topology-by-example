---
name: A space that is biconnected and a topological manifold with boundary has a countable dispersion set
kind: implication
hypotheses:
- biconnected
- topological-manifold-with-boundary
conclusion: has-countable-dispersion-set
status: lean
lean: TopologyByExample.ForbiddenTriples.T748
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T748 _ _ inferInstance hn h2)
---
## Statement

If a space $X$ [is biconnected](../properties/biconnected.md) and [is a topological manifold with boundary](../properties/topological-manifold-with-boundary.md), then $X$ [has a countable dispersion set](../properties/has-countable-dispersion-set.md).

## Proof

$X$ [is locally an $n$-dimensional Euclidean half-space](topological-manifold-with-boundary-implies-locally-n-euclidean-half-space.md), [is locally a Euclidean half-space](locally-n-euclidean-half-space-implies-locally-euclidean-half-space.md), and [is weakly locally compact](locally-euclidean-half-space-implies-weakly-locally-compact.md). It follows that $X$ [is Hausdorff](topological-manifold-with-boundary-implies-t2.md) and [has at most one point](weakly-locally-compact-t2-biconnected-implies-subsingleton.md).

By the [classification](subsingleton-characterisation.md), $X$ is homeomorphic to the [empty space](../spaces/empty-space/index.md) or the [one-point space](../spaces/one-point-space/index.md), so it has a countable dispersion set. $\blacksquare$

## Examples

* [The countably incomplete uniform ultrafilter topology on $\omega_1 \times \mathbb{N}$](../spaces/uniform-ultrafilter-omega1/index.md) is biconnected and has no countable dispersion set.
* [The one-point space](../spaces/one-point-space/index.md) is biconnected and is a topological manifold with boundary.
* [The closed annulus](../spaces/closed-annulus/index.md) has no countable dispersion set and is a topological manifold with boundary.
