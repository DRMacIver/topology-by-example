---
name: Tree with the branch cuts topology
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.BranchCuts.Space
  module: TopologyByExample.Spaces.BranchCuts
forms:
  subject: the tree with the branch cuts topology
---
## Definition

As in the [tree of cofinite branches](../cofinite-branch-tree/index.md),
take all finite words in pairs of natural numbers, including the
empty word. The branch $B(x,n)$ consists of the words $w(n,j)x$
for $j\in\mathbb N$ and arbitrary finite words $w$.

Take as a subbasis the following sets for each word $x$ and each
$n\in\mathbb N$.

- The branch $B(x,n)$.
- The complement of $\{x\}\cup B(x,n)$.
- The complement of $\{x\}$.

## Description

The first two sets retain a separation of the complement of $x$.
This gives a [countable](countable.md),
[second countable](second-countable.md), [T₁](t1.md) space
that is [quasi-regular](quasi-regular.md) and in which
[every point is a cut point](cut-point-space.md).
