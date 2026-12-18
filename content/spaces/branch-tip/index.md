---
name: Binary tree with a generic tip
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.BranchTip.Space
  module: TopologyByExample.Spaces.BranchTipMore
forms:
  subject: the binary tree with a generic tip
---
## Definition

Take the finite binary words, including the empty word $r$, and
adjoin a point $p$ called the tip. Order the words by extension and
put $p$ above every word. For an infinite binary sequence $a$, let
$L_a$ be the set of all its finite initial segments. Call $L_a$ a
*branch*. The tip belongs to no branch.

Besides the empty set, the open sets are the nonempty upper sets
whose complements lie in finite unions of branches. The condition
on complements passes to nonempty unions and finite intersections.
In particular, every branch is closed.

Equivalently, identify a word with the set of infinite binary sequences
extending it and $p$ with the empty set. The order is then reverse
inclusion.

## Description

The branches make every subset [compact](noetherian.md), since the
part of a set on one branch has a shortest word whenever it is nonempty.
The tip has [no countable neighbourhood basis](first-countable.md),
although [sequences witness closure](frechet-urysohn.md) at every point.
