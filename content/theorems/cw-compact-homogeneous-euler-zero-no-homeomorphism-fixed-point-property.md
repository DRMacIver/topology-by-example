---
name: Fixed-point-free homeomorphisms of compact homogeneous CW-complexes
kind: implication
hypotheses: [cw-complex, compact, homogeneous, euler-characteristic-zero]
conclusion: ~homeomorphism-fixed-point-property
status: lean
lean: TopologyByExample.CWComplexes.cw_compact_homogeneous_eulerCharacteristicZero_not_hfpp
---
## Statement

Every [compact](../properties/compact.md)
[homogeneous](../properties/homogeneous.md)
[CW-complex](../properties/cw-complex.md) of
[Euler characteristic zero](../properties/euler-characteristic-zero.md)
admits a homeomorphism without fixed points.

## Proof

Suppose [every homeomorphism of $X$ has a fixed point](../properties/homeomorphism-fixed-point-property.md).
Applying this to the identity gives a point of $X$. Compactness and
homogeneity then give [connectedness](compact-homogeneous-hfpp-implies-connected.md).
The [Euler criterion for homogeneous CW-complexes](cw-homogeneous-euler-isotopy.md)
gives an isotopy from the identity to a fixed-point-free homeomorphism,
a contradiction. $\blacksquare$
