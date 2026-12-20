---
name: Ray of rationally acyclic complexes with torsion in both fundamental group and homology
aliases: [Mixed icosahedral and Moore ray]
family: attached-rays
hypothesis: [rational, first, nonabelian, group-torsion, homology-torsion]
order: 3
witness: {A: TopologyByExample.AttachedRay.mixed}
witness_proofs:
  rational: TopologyByExample.SuspendedWedge.rational
  first: TopologyByExample.SuspendedWedge.first
  nonabelian: TopologyByExample.SuspendedWedge.nonabelian
  group-torsion: TopologyByExample.SuspendedWedge.torsion
  homology-torsion: TopologyByExample.SuspendedWedge.not_torsionFreeHomologySpace
example: the wedge of two binary icosahedral complexes and the suspended projective plane
example_name: the mixed icosahedral and Moore ray
construction: base
forms:
  subject: a ray of rationally acyclic complexes with torsion in both fundamental group and homology
---
## Definition

Take a path connected rationally acyclic compact CW-complex with
$H_1=0$, nonabelian fundamental group and torsion both in that group
and in integral homology. Form the [ray of copies](../../families/attached-rays/index.md)
at a fixed vertex.

For the **mixed icosahedral and Moore ray** use the wedge of
[the double icosahedral complex](../wedge-two-acyclic-icosahedral-complexes/index.md)
and the [suspended projective plane](../suspended-projective-plane/index.md),
identifying a vertex of the former with a pole of the latter.

## Description

Each summand retracts from the wedge by collapsing the other.
The icosahedral summands supply
[noncommuting loops](../poincare-homology-sphere-minus-open-ball/abelian-fundamental-group.md)
and [torsion in the fundamental group](../poincare-homology-sphere-minus-open-ball/torsion-free-fundamental-group.md).
The suspension supplies [torsion in degree two](../suspended-projective-plane/torsion-free-homology.md).
The reduced homology of the wedge is the direct sum in each degree
by Mayer–Vietoris, using a contractible open star and an open cone
at the joining point to enlarge the summands. This gives rational
acyclicity and vanishing integral first homology.

On the ray both the [fundamental group](../../families/attached-rays/values/finitely-generated-fundamental-group.md)
and [integral homology](../../families/attached-rays/values/finitely-generated-homology.md)
fail to be finitely generated.
