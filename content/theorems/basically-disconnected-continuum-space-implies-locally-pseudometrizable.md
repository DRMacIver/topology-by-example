---
name: A space that is basically disconnected and a continuum is locally pseudometrizable
kind: implication
hypotheses:
- basically-disconnected
- continuum-space
conclusion: locally-pseudometrizable
status: lean
lean: TopologyByExample.ForbiddenTriples.T784
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T784 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [is basically disconnected](../properties/basically-disconnected.md) and [is a continuum](../properties/continuum-space.md), then $X$ [is locally pseudometrizable](../properties/locally-pseudometrizable.md).

## Proof

$X$ [is connected](continuum-space-implies-connected.md), [is compact](continuum-space-implies-compact.md), and [is Hausdorff](continuum-space-implies-t2.md). It follows that $X$ [is realcompact](compact-hausdorff-implies-realcompact.md), [is completely regular](realcompact-implies-completely-regular.md), and [is strongly zero-dimensional](basically-disconnected-implies-strongly-zero-dimensional.md).

It follows that $X$ [is zero-dimensional](completely-regular-strongly-zero-dimensional-implies-zero-dimensional.md), [is indiscrete](connected-zero-dimensional-implies-indiscrete.md), and [is sober](t2-implies-sober.md). It follows that $X$ [is T₀](sober-implies-t0.md) and [has at most one point](indiscrete-t0-implies-subsingleton.md).

By the [classification](subsingleton-characterisation.md), $X$ is homeomorphic to the [empty space](../spaces/empty-space/index.md) or the [one-point space](../spaces/one-point-space/index.md), so it is locally pseudometrizable. $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) is basically disconnected and is a continuum.
* [The Sierpiński space](../spaces/sierpinski-space/index.md) is basically disconnected and is not locally pseudometrizable.
* [Helly space](../spaces/helly-space/index.md) is a continuum and is not locally pseudometrizable.
