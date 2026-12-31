---
name: 'Simply connected neighbourhoods and torsion in finite-dimensional coherent $R_0$ $k_2$-spaces'
kind: implication
hypotheses: [weakly-locally-simply-connected, r0, coherent, k2-space, finite-dimensional, aspherical]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.KolmogorovQuotient.torsion_of_tests
lean_proof: >-
  TopologyByExample.KolmogorovQuotient.torsion_of_tests
  (TopologyByExample.CWComplexes.SemilocallySimple.of_weak h1)
---
## Statement

Suppose $X$ is [finite-dimensional](../properties/finite-dimensional.md),
[aspherical](../properties/aspherical.md) and
[weakly locally simply connected](../properties/weakly-locally-simply-connected.md).
If $X$ is a [coherent](../properties/coherent.md)
[$R_0$](../properties/r0.md) [$k_2$-space](../properties/k2-space.md),
then $X$ has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

Finite dimension and $R_0$ give [quasi-sobriety](r0-finite-dimensional-implies-quasi-sober.md)
and hence [well-filteredness](quasi-sober-implies-well-filtered.md).
Every compact saturated set is therefore
[closed](r0-coherent-well-filtered-k2-weakly-locally-compact-implies-locally-relatively-compact.md).
The saturation of the image of each singular simplex is compact,
since an open union covering the image covers its saturation.
Thus the closure of the image, a closed subset of this saturation,
is compact.

In the interior of a simply connected neighbourhood, paths with
common endpoints are homotopic relative to those endpoints in
the larger neighbourhood and hence in $X$.
Apply the [path refinement argument](aspherical-refined-path-torsion.md). $\blacksquare$
