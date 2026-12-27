---
name: Hausdorffness and covering dimension of a ray space
kind: transfer
operator: ray-resolution
clauses:
  - [~arg1.r0, result.t2]
  - [~result.t2, arg1.r0]
  - [~arg1.r0, result.dim-at-most-one]
  - [~result.dim-at-most-one, arg1.r0]
  - [~arg1.r0, result.finite-dimensional]
  - [~result.finite-dimensional, arg1.r0]
status: lean
lean: TopologyByExample.RaySpace.finiteDimensional_iff
lean_proof: >-
  ⟨TopologyByExample.RaySpace.t2_iff.mpr,
  TopologyByExample.RaySpace.t2_iff.mp,
  TopologyByExample.RaySpace.dimAtMostOne_iff.mpr,
  TopologyByExample.RaySpace.dimAtMostOne_iff.mp,
  TopologyByExample.RaySpace.finiteDimensional_iff.mpr,
  TopologyByExample.RaySpace.finiteDimensional_iff.mp⟩
---
## Statement

For the [ray space](../operators/ray-resolution.md) $R(X)$,
the following are equivalent.

* $X$ is [$R_0$](../properties/r0.md).
* $R(X)$ is [Hausdorff](../properties/t2.md).
* $R(X)$ has [covering dimension at most one](../properties/dim-at-most-one.md).
* $R(X)$ is [finite-dimensional](../properties/finite-dimensional.md).

## Proof

*If $X$ is $R_0$.* There are no strict specialisations. The basic
sets are intervals in single rays, giving a homeomorphism to
$X_{\mathrm{disc}}\times(0,\infty)$, where the label set carries
the discrete topology. This product is Hausdorff. An open ray has
[dimension at most one](embeddable-in-real-line-implies-dim-at-most-one.md)
and a [discrete factor preserves this bound](product-dimension-discrete-or-compact-zd.md).

*If $X$ fails $R_0$.* There are labels $p<q$. The sequence
$(q,1/n)$, $n\geq1$, converges to every point on the ray labelled
$p$. This prevents Hausdorffness. Since the space is
[$T_1$](ray-space-t1.md), the
[bound on the number of limits](covering-dimension-bounds-limits.md)
rules out every finite covering dimension. $\blacksquare$
