---
name: A space that is strongly connected and a topological manifold is punctiform
kind: implication
hypotheses:
- strongly-connected
- topological-manifold
conclusion: punctiform
status: lean
lean: TopologyByExample.ForbiddenTriples.T825
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T825 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is strongly connected](../properties/strongly-connected.md) and [is a topological manifold](../properties/topological-manifold.md), then $X$ [is punctiform](../properties/punctiform.md).

## Proof

$X$ [is Hausdorff](topological-manifold-implies-t2.md), [is locally $n$-Euclidean](topological-manifold-implies-locally-n-euclidean.md), and [is locally Euclidean](locally-n-euclidean-implies-locally-euclidean.md). It follows that $X$ [is weakly locally compact](locally-euclidean-implies-weakly-locally-compact.md), [is regular](t2-weakly-locally-compact-implies-regular.md), and [is completely regular](regular-weakly-locally-compact-implies-completely-regular.md).

It follows that $X$ [is sober](t2-implies-sober.md), [is T₀](sober-implies-t0.md), and [is functionally Hausdorff](completely-regular-t0-implies-functionally-hausdorff.md). It follows that $X$ [has at most one point](strongly-connected-functionally-hausdorff-implies-subsingleton.md).

By the [classification](subsingleton-characterisation.md), $X$ is homeomorphic to the [empty space](../spaces/empty-space/index.md) or the [one-point space](../spaces/one-point-space/index.md), so it is punctiform. $\blacksquare$

## Examples

* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is not punctiform and is strongly connected.
* [The circle](../spaces/circle/index.md) is not punctiform and is a topological manifold.
* [The one-point space](../spaces/one-point-space/index.md) is strongly connected and is a topological manifold.
