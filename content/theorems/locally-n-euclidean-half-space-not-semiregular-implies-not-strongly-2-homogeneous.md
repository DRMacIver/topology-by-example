---
name: A space that is locally an $n$-dimensional Euclidean half-space and not semiregular is not strongly 2-homogeneous
kind: implication
hypotheses:
- locally-n-euclidean-half-space
- ~semiregular
conclusion: ~strongly-2-homogeneous
status: lean
lean: TopologyByExample.ForbiddenTriples.T691
lean_proof: (fun hn ↦ @TopologyByExample.ForbiddenTriples.T691 _ _ h1 h2 hn)
---
## Statement

If a space $X$ [is locally an $n$-dimensional Euclidean half-space](../properties/locally-n-euclidean-half-space.md) and [is not semiregular](../properties/semiregular.md), then $X$ [is not strongly 2-homogeneous](../properties/strongly-2-homogeneous.md).

## Proof

$X$ [is locally a Euclidean half-space](locally-n-euclidean-half-space-implies-locally-euclidean-half-space.md), [is weakly locally compact](locally-euclidean-half-space-implies-weakly-locally-compact.md), and [is not regular](regular-implies-semiregular.md). It follows that $X$ [is not Hausdorff](t2-weakly-locally-compact-implies-regular.md), [is locally metrizable](locally-euclidean-half-space-implies-locally-metrizable.md), and [is locally Hausdorff](locally-metrizable-implies-locally-hausdorff.md).

It follows that $X$ [is quasi-sober](locally-hausdorff-implies-quasi-sober.md). Since $X$ is not semiregular, it is nonempty.

It follows that $X$ [is locally pseudometrizable](locally-metrizable-implies-locally-pseudometrizable.md), [is R₀](locally-pseudometrizable-implies-r0.md), and [is not completely regular](completely-regular-implies-regular.md). It follows that $X$ [does not admit a topological group structure](admits-group-implies-completely-regular.md), [is not indiscrete](indiscrete-nonempty-implies-admits-topological-group-structure.md), and [has no generic point](has-generic-point-r0-implies-indiscrete.md).

It follows that $X$ [is not hyperconnected](quasi-sober-hyperconnected-implies-has-generic-point.md). Thus $X$ [is not strongly 2-homogeneous](strongly-2-homogeneous-not-t2-implies-hyperconnected.md). $\blacksquare$

## Examples

* [The telophase space](../spaces/telophase/index.md) is locally an $n$-dimensional Euclidean half-space and is not semiregular.
* [The real line](../spaces/real-line/index.md) is locally an $n$-dimensional Euclidean half-space and is strongly 2-homogeneous.
* [The cocountable topology on $\mathbb{R}$](../spaces/cocountable-reals/index.md) is not semiregular and is strongly 2-homogeneous.
