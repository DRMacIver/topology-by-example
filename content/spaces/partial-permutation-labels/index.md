---
name: Partial permutation labels
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.PartialPermutationLabels.nonempty}
lean:
  type: TopologyByExample.PartialPermutationLabels.Space
  module: TopologyByExample.Spaces.PartialPermutationLabels
forms:
  subject: the space of partial permutation labels
---
## Definition

Let $G$ be the group of permutations of $\mathbb R$ with countable
support. Take the space $E$ of partial functions $\mathbb N\rightharpoonup G$
with nonempty domain. A basic open set prescribes a nonempty finite list of values,
leaving all other positions unrestricted, including whether they are
defined. Act by $G$ through simultaneous left multiplication on the
defined values. Give $X=E/G$ the quotient topology.

## Description

In the [permutation label space](../permutation-label-space/index.md)
both the domain and its complement must be infinite. Here one can
use the nonempty finite prescriptions themselves as points. Their
[open principal upper sets](b-space.md) give a basis of compact
neighbourhoods. The space is [aspherical](aspherical.md) and
[acyclic](acyclic.md), with [torsion in its fundamental group](torsion-free-fundamental-group.md).
