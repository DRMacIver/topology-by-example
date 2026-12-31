---
name: Tree with cocountable branching
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.CocountableBranchTree.Space
  module: TopologyByExample.Spaces.CocountableBranchTree
forms:
  subject: the tree with cocountable branching
---
## Definition

The points are finite words in the alphabet $\mathcal P(\mathbb N)$,
including the empty word. The children of a word $s$ are the words
$as$ obtained by prepending a letter $a$. The *subtree* at $s$ consists
of all words ending in $s$, including $s$ itself.

A set is open if it includes all but countably many children of each
of its members. This condition is preserved by arbitrary unions and
finite intersections, and holds for the empty set and the whole tree.

## Description

The tree is [Hausdorff](t2.md). The layers of words of each length
give a [discrete cover with closed initial segments](weakly-sigma-discrete.md).
Even and odd lengths give [two disjoint dense sets](resolvable.md).
Any two dense $G_\delta$ sets [have dense intersection](../../theorems/almost-p-space-implies-volterra.md), since
[every $G_\delta$ is open](p-space.md).
