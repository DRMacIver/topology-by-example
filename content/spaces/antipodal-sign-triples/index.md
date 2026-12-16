---
name: Antipodal quotient of the nonzero sign triples
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.SignTriples.nonempty}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.SignTriples.nontrivial}
lean:
  type: TopologyByExample.SignTriples.Space
  module: TopologyByExample.Theorems.AlgebraicTopology.Bundle04
forms:
  subject: the antipodal quotient of the nonzero sign triples
---
## Definition

On the [space of nonzero sign triples](../nonzero-sign-triples/index.md)
identify $v$ with $-v$, where negation interchanges the two nonzero
signs in each coordinate and fixes zero. Give the set of orbits the
quotient topology.

## Description

The quotient is [finite](finite.md) and [$T_0$](t0.md).
Its [fundamental group](results/fundamental-group.md) is cyclic of order
two, and its [integral homology has torsion](torsion-free-homology.md).
The three coordinates give an open cover showing that
[its dimension exceeds one](dim-at-most-one.md).
