---
name: Boolean incidence sum
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.Spaces.Incidence.Periodic.System.inhabitedSum, lean_proof: "TopologyByExample.Spaces.Incidence.Periodic.System.inhabitedSum TopologyByExample.Spaces.Incidence.Periodic.spectrum"}
lean:
  type: TopologyByExample.Spaces.Incidence.Periodic.spectrum.total
  module: TopologyByExample.Spaces.PeriodicSpectrum
forms:
  subject: the Boolean incidence sum
---
## Definition

For each infinite binary sequence take a copy of the direct sum of
countably many groups of order two. Give each copy an
[incidence topology](../../families/incidence-spaces/index.md).
Choose the label sets so that different copies have different sets
of multiplicities of nonidentity differences. Take the topological
sum of these spaces.

Such choices can be made by branching at each finite stage of the
label construction. Take the next difference in a fixed enumeration, substituting a fresh
nonidentity difference if this one is the identity or has already
been processed. Make its
multiplicity greater than every previously fixed multiplicity.
For the other branch make it larger still. Continue along each branch, always
assigning new multiplicities above the previous ones. At the first split
between two sequences the smaller multiplicity occurs on only one
branch and can never be added on the other.

## Description

The [orbits](open-orbits.md) are countable and open, yet the space
is [nonseparable](separable.md). The homeomorphisms act by
[independent translations](abelian-homeomorphism-group.md).
