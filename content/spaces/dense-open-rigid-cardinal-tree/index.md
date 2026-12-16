---
name: Rigid cardinal-labelled tree with its dense open sets
aliases: []
construction: base
lean:
  type: TopologyByExample.Spaces.DenseTree.Y
  module: TopologyByExample.Spaces.GroupsAndActions.Bundle08
forms:
  subject: the rigid cardinal-labelled tree with its dense open sets
---
## Definition

Let $T$ be the [rigid cardinal-labelled tree](../rigid-cardinal-tree/index.md). The space has
the points of $T$, and its open sets are the empty set and the dense open subsets of $T$.

## Description

Any two nonempty open sets meet, so the space is [hyperconnected](hyperconnected.md).

A set $S$ with fewer points than the alphabet is nowhere dense in $T$. Indeed, every nonempty
open set of $T$ contains some $B(x, S')$ with $|S'| < \kappa(x)$, and so contains the subtrees
below more than $|S|$ children of $x$; one of these subtrees misses $S$, and it is open in $T$.
The closure of $S$ in $T$ is then also nowhere dense, so its complement is a dense open set of $T$:
the closure of $S$ is the same in both topologies. In particular countable sets remain closed, so
the space is [$T_1$](t1.md), and the least size of a set accumulating at a point is the same as in
$T$, so the space is [rigid](rigid.md).
