---
name: Ray of simply connected rationally acyclic complexes with torsion in homology
aliases: [Moore ray]
family: attached-rays
hypothesis: [rational, simple, homology-torsion]
order: 2
witness: {A: TopologyByExample.AttachedRay.moore}
witness_proofs:
  rational: TopologyByExample.SuspendedPlane.rational
  simple: TopologyByExample.SuspendedPlane.simply
  homology-torsion: TopologyByExample.SuspendedPlane.torsion
example: the suspension of the real projective plane
example_name: the Moore ray
construction: base
forms:
  subject: a ray of simply connected rationally acyclic complexes with torsion in homology
---
## Definition

Form the [ray of copies](../../families/attached-rays/index.md) of a
simply connected rationally acyclic compact CW-complex with torsion in
integral homology. For the **Moore ray** take the
[suspended real projective plane](../suspended-projective-plane/index.md),
with a fixed vertex. This is a model of $M(\mathbb Z/2,2)$.
Indeed, Mayer–Vietoris for the two open cones shifts the
[reduced integral homology of the projective plane](../real-projective-plane/finitely-generated-homology.md)
up one degree.

## Description

The Moore ray is [simply connected](../../families/attached-rays/values/simply-connected.md).
Each copy contributes a [class of order two in degree two](../suspended-projective-plane/torsion-free-homology.md),
and retraction
onto that copy kills the classes from all the others.
Thus [finite generation fails](../../families/attached-rays/values/finitely-generated-homology.md)
even in degree two.
