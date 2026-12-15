---
name: A space that is strongly connected and a topological manifold with boundary has fewer than three points
kind: implication
hypotheses:
- strongly-connected
- topological-manifold-with-boundary
conclusion: ~at-least-three-points
status: lean
lean: TopologyByExample.ForbiddenTriples.T376
lean_proof: (fun hn ↦ @TopologyByExample.ForbiddenTriples.T376 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is strongly connected](../properties/strongly-connected.md) and [is a topological manifold with boundary](../properties/topological-manifold-with-boundary.md), then $X$ [has fewer than three points](../properties/at-least-three-points.md).

## Proof

$X$ [is Hausdorff](topological-manifold-with-boundary-implies-t2.md), [is locally an $n$-dimensional Euclidean half-space](topological-manifold-with-boundary-implies-locally-n-euclidean-half-space.md), and [is locally a Euclidean half-space](locally-n-euclidean-half-space-implies-locally-euclidean-half-space.md). It follows that $X$ [is weakly locally compact](locally-euclidean-half-space-implies-weakly-locally-compact.md), [is regular](t2-weakly-locally-compact-implies-regular.md), and [is completely regular](regular-weakly-locally-compact-implies-completely-regular.md).

It follows that $X$ [is sober](t2-implies-sober.md), [is T₀](sober-implies-t0.md), and [is functionally Hausdorff](completely-regular-t0-implies-functionally-hausdorff.md). It follows that $X$ [has at most one point](strongly-connected-functionally-hausdorff-implies-subsingleton.md).

Thus $X$ [has fewer than three points](at-least-three-points-implies-nontrivial.md). $\blacksquare$

## Examples

* [He's locally compact dcpo](../spaces/he-dcpo/index.md) has at least three points and is strongly connected.
* [The unit interval](../spaces/unit-interval/index.md) has at least three points and is a topological manifold with boundary.
* [The one-point space](../spaces/one-point-space/index.md) is strongly connected and is a topological manifold with boundary.
