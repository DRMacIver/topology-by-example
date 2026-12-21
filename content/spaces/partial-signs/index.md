---
name: Partial signs
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.PartialSigns.nonempty}
lean:
  type: TopologyByExample.PartialSigns.Space
  module: TopologyByExample.Spaces.PartialSigns
forms:
  subject: the space of partial signs
---
## Definition

Consider all nonempty partial functions from $\mathbb N$ to $\{+1,-1\}$.
A basic open set prescribes a nonempty finite list of signs at specified indices.
Identify each function with its negative and give the resulting set the
quotient topology.

## Description

This is the [partial labelling construction](../partial-permutation-labels/index.md)
with the two-element group. The projection has just two sheets and
the space is [coherent](coherent.md). The [fundamental group](results/fundamental-group.md)
has order two.
