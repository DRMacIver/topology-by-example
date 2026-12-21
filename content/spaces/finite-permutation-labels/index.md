---
name: Finite permutation labellings
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.FinitePermutationLabels.nonempty}
lean:
  type: TopologyByExample.FinitePermutationLabels.Space
  module: TopologyByExample.Spaces.FinitePermutationLabels
forms:
  subject: the space of finite permutation labellings
---
## Definition

Let $G$ be the group of countably supported permutations of $\mathbb R$.
Take partial functions from $\mathbb N$ to $G$ with nonempty finite
domain. A basic open set consists of all extensions of one such
function. Identify labellings that differ by simultaneous left
multiplication by an element of $G$ and use the quotient topology.

## Description

The [one-coordinate cover](metacompact.md) is point finite. The [corresponding cover](../partial-permutation-labels/countably-metacompact.md)
fails to be point finite when infinite domains are allowed. The [fundamental group](results/fundamental-group.md)
is still $G$.
