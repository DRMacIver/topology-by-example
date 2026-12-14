---
name: Rigid cardinal-labelled tree with its dense open sets
aliases: []
construction: base
lean:
  type: TopologyByExample.Spaces.DenseTree.Y
  module: TopologyByExample.Spaces.RigidTreeProperties
forms:
  subject: the rigid cardinal-labelled tree with its dense open sets
---
## Definition

Let $T$ be the [rigid cardinal-labelled tree](../rigid-cardinal-tree/index.md). The space has
the points of $T$, and its open sets are the empty set and the dense open subsets of $T$.

## Description

Any two nonempty open sets meet, so the space is [hyperconnected](hyperconnected.md). A set with
fewer points than the alphabet is nowhere dense in $T$, so the closure of a countable set does not grow
when the topology is coarsened: the space is still [$T_1$](t1.md), and the least size of a set
accumulating at a point still distinguishes the points, so the space is [rigid](rigid.md).
