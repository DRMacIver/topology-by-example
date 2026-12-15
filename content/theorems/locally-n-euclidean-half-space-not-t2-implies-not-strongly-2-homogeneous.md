---
name: A space that is locally an $n$-dimensional Euclidean half-space and not Hausdorff is not strongly 2-homogeneous
kind: implication
hypotheses:
- locally-n-euclidean-half-space
- ~t2
conclusion: ~strongly-2-homogeneous
status: lean
lean: TopologyByExample.ForbiddenTriples.T692
lean_proof: (fun hn ↦ @TopologyByExample.ForbiddenTriples.T692 _ _ h1 hn h2)
---
## Statement

If a space $X$ [is locally an $n$-dimensional Euclidean half-space](../properties/locally-n-euclidean-half-space.md) and [is not Hausdorff](../properties/t2.md), then $X$ [is not strongly 2-homogeneous](../properties/strongly-2-homogeneous.md).

## Proof

$X$ [is locally a Euclidean half-space](locally-n-euclidean-half-space-implies-locally-euclidean-half-space.md), [is locally metrizable](locally-euclidean-half-space-implies-locally-metrizable.md), and [is locally Hausdorff](locally-metrizable-implies-locally-hausdorff.md). It follows that $X$ [is T₁](locally-hausdorff-implies-t1.md), [is quasi-sober](locally-hausdorff-implies-quasi-sober.md), and [is T₀](t1-implies-t0.md).

It follows that $X$ [is sober](quasi-sober-t0-implies-sober.md). Every [space with at most one point](subsingleton-characterisation.md) is Hausdorff. Since $X$ is not Hausdorff, it has at least two points.

It follows that $X$ [is not hyperconnected](hyperconnected-t1-sober-implies-subsingleton.md). Thus $X$ [is not strongly 2-homogeneous](strongly-2-homogeneous-not-t2-implies-hyperconnected.md). $\blacksquare$

## Examples

* [The real line](../spaces/real-line/index.md) is locally an $n$-dimensional Euclidean half-space and is strongly 2-homogeneous.
* [The telophase space](../spaces/telophase/index.md) is locally an $n$-dimensional Euclidean half-space and is not Hausdorff.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is strongly 2-homogeneous and is not Hausdorff.
