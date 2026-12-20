---
name: Ray of acyclic aspherical complexes with nonabelian fundamental group
aliases: [Higman ray]
family: attached-rays
hypothesis: [acyclic, aspherical, nonabelian]
order: 4
witness: {A: TopologyByExample.AttachedRay.higman}
witness_proofs:
  acyclic: TopologyByExample.HigmanAsphericalRealization.acyclic
  aspherical: TopologyByExample.HigmanAsphericalRealization.asph
  nonabelian: TopologyByExample.HigmanAsphericalRealization.nonabelian
example: the four-block complex with Higman fundamental group
example_name: the Higman ray
construction: base
forms:
  subject: a ray of acyclic aspherical complexes with nonabelian fundamental group
---
## Definition

Take a compact path connected CW-complex that is acyclic and aspherical
and has nonabelian fundamental group. Attach copies at the nonnegative
integers as in the [ray construction](../../families/attached-rays/index.md).

For the **Higman ray** the attachment is the
[four-block Higman complex](../higman-four-block-complex/index.md).

## Description

The ray remains [acyclic](../../families/attached-rays/values/acyclic.md)
and [aspherical](../../families/attached-rays/values/aspherical.md).
Its [fundamental group](../../families/attached-rays/values/finitely-generated-fundamental-group.md)
requires infinitely many generators, since a finite list of loops misses
all but finitely many of the attached complexes.
