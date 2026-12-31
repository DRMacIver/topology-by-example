---
name: 'Based loops and torsion in finite-dimensional coherent $R_0$ $k_2$-spaces'
kind: implication
hypotheses: [semilocally-simply-connected, locally-path-connected, r0, coherent, k2-space, finite-dimensional, aspherical]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.KolmogorovQuotient.torsion_of_tests
lean_proof: >-
  TopologyByExample.KolmogorovQuotient.torsion_of_tests
  (TopologyByExample.Escape.of_loops_at_centres h1)
---
## Statement

Suppose $X$ is [finite-dimensional](../properties/finite-dimensional.md),
[aspherical](../properties/aspherical.md),
[locally path connected](../properties/locally-path-connected.md) and
[semilocally simply connected](../properties/semilocally-simply-connected.md).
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

Take a path connected open neighbourhood in which loops at the
centre contract in $X$. Conjugating by paths to the centre shows
that any two paths in the neighbourhood with common endpoints
are homotopic in $X$ relative to their endpoints.
Apply the [path refinement argument](aspherical-refined-path-torsion.md). $\blacksquare$
