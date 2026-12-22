---
name: Finite permutation labellings with restriction neighbourhoods
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.DualPermutationLabels.nonempty}
lean:
  type: TopologyByExample.DualPermutationLabels.Space
  module: TopologyByExample.Spaces.DualPermutationLabels
forms:
  subject: the space of finite permutation labellings with restriction neighbourhoods
---
## Definition

As in the [space of finite permutation labellings](../finite-permutation-labels/index.md),
take functions on nonempty finite subsets of $\mathbb N$ with values
in the group $G$ of countably supported permutations of $\mathbb R$.
Give each labelling the least open neighbourhood consisting of all
its restrictions to nonempty subsets of its domain. Take the quotient
under simultaneous left multiplication of the labels by elements of $G$.

## Description

Every point has a [finite neighbourhood](locally-finite.md).
The [higher homotopy groups](aspherical.md) vanish and the
[fundamental group](results/fundamental-group.md) is $G$.
