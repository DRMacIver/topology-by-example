---
name: Ray of acyclic complexes with nonabelian fundamental group containing torsion
aliases: [Icosahedral ray]
family: attached-rays
hypothesis: [acyclic, nonabelian, group-torsion]
order: 1
witness: {A: TopologyByExample.AttachedRay.icosahedral}
witness_proofs:
  acyclic: TopologyByExample.PoincareMinusBall.acyclic
  nonabelian: TopologyByExample.IcosahedralWitnesses.K.not_abelian
  group-torsion: TopologyByExample.IcosahedralWitnesses.K.not_torsionFree
example: the acyclic binary icosahedral 2-complex
example_name: the icosahedral ray
construction: base
forms:
  subject: a ray of acyclic complexes with nonabelian fundamental group containing torsion
---
## Definition

Form the [ray of copies](../../families/attached-rays/index.md) of an
acyclic compact CW-complex with nonabelian fundamental group containing
torsion. For the **icosahedral ray** $X$ take the
[acyclic binary icosahedral 2-complex](../poincare-homology-sphere-minus-open-ball/index.md)
and attach each copy at the same chosen vertex.

## Description

The ray is [acyclic](../../families/attached-rays/values/acyclic.md)
although its [fundamental group is not finitely generated](../../families/attached-rays/values/finitely-generated-fundamental-group.md).
The [product with the three-sphere](../icosahedral-ray-cross-three-sphere/index.md)
retains this failure of finite generation and has the homology of the three-sphere.
