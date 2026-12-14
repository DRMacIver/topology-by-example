---
name: Rigid ordered tree
aliases: []
construction: base
lean:
  type: TopologyByExample.Spaces.OrderedTree.X
  module: TopologyByExample.Spaces.RigidTreeProperties
forms:
  subject: the rigid ordered tree
---
## Definition

Label each finite word $x$ over a large alphabet by a regular uncountable cardinal $\kappa(x)$,
distinct words receiving distinct labels. The children of $x$ are arranged on both sides of $x$
in two transfinite sequences of length $\kappa(x)$ converging to $x$, one from the left and one
from the right, and the whole tree is ordered lexicographically, each subtree forming an interval.
The space is this linearly ordered set with its order topology.

## Description

The space is [linearly orderable](linearly-orderable.md). Every countable set is closed, and the
least size of a set accumulating at $x$ without containing it is $\kappa(x)$; since the labels
are distinct, the space is [rigid](rigid.md).
