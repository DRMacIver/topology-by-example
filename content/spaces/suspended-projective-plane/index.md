---
name: Suspension of the real projective plane
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.SuspendedPlane.nonempty}
lean:
  type: TopologyByExample.SuspendedPlane
  module: TopologyByExample.Spaces.CWComplexes.Bundle07
forms:
  subject: the suspension of the real projective plane
---
## Definition

Write $P$ for the [real projective plane](../real-projective-plane/index.md).
In $P\times[0,1]$, collapse $P\times\{0\}$ and $P\times\{1\}$ each to a
point, keeping the two points distinct. The quotient is the *suspension*
of $P$. The two distinguished points are its *poles*.

## Description

The suspension is [simply connected](simply-connected.md) and
[rationally acyclic](rationally-acyclic.md). Its
[second integral homology group](torsion-free-homology.md) has order two.
There are exactly two homeomorphism orbits. Indeed the poles and their
complement each lie in [a single orbit](finitely-many-orbits.md), and the
space is [not homogeneous](homogeneous.md).
