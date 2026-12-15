---
name: A space that is strongly connected and a topological manifold has at most one point
kind: implication
hypotheses:
- strongly-connected
- topological-manifold
conclusion: subsingleton
status: lean
lean: TopologyByExample.ForbiddenTriples.T362
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T362 _ _ inferInstance hn h2)
---
## Statement

If a space $X$ [is strongly connected](../properties/strongly-connected.md) and [is a topological manifold](../properties/topological-manifold.md), then $X$ [has at most one point](../properties/subsingleton.md).

## Proof

$X$ [is Hausdorff](topological-manifold-implies-t2.md), [is locally $n$-Euclidean](topological-manifold-implies-locally-n-euclidean.md), and [is locally Euclidean](locally-n-euclidean-implies-locally-euclidean.md). It follows that $X$ [is weakly locally compact](locally-euclidean-implies-weakly-locally-compact.md), [is regular](t2-weakly-locally-compact-implies-regular.md), and [is completely regular](regular-weakly-locally-compact-implies-completely-regular.md).

It follows that $X$ [is sober](t2-implies-sober.md), [is T₀](sober-implies-t0.md), and [is functionally Hausdorff](completely-regular-t0-implies-functionally-hausdorff.md). Thus $X$ [has at most one point](strongly-connected-functionally-hausdorff-implies-subsingleton.md). $\blacksquare$

## Examples

* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is strongly connected and has at least two points.
* [The one-point space](../spaces/one-point-space/index.md) is strongly connected and is a topological manifold.
* [The circle](../spaces/circle/index.md) has at least two points and is a topological manifold.
