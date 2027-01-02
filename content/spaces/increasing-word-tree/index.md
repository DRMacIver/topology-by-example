---
name: Tree of increasing words
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.Alpha.Tree.Point
  module: TopologyByExample.Spaces.PairAlphaTree
forms:
  subject: the tree of increasing words
---
## Definition

Take the set $T$ of all finite subsets of $\mathbb N$. Regard a point as a
word by listing its elements in increasing order. The empty word is the
*root* $r$. For $x\subseteq\mathbb N$, the *branch* $B_x$ consists of all
finite initial segments of the increasing enumeration of $x$.

Every point except $r$ is isolated. A set containing $r$ is open if it
contains all but finitely many points of each set meeting every branch
in a finite set. The condition is preserved by enlarging the set and by
taking finite intersections.

## Description

This [countable](countable.md) tree has
[property $\alpha_3$](alpha-3.md) and
[the full transversal dichotomy](full-transversal-dichotomy.md).
It [fails $\alpha_2$](alpha-2.md).
The immediate successors of each word form a set converging to $r$,
yet any set meeting all these sets of successors contains infinitely
many words on a single branch.
