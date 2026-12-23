---
name: Tree of cofinite blocks
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.CofiniteTree.Space
  module: TopologyByExample.Spaces.CofiniteTree
forms:
  subject: the tree of cofinite blocks
---
## Definition

The points are finite words over $\{0,1\}\times\mathbb N$, including
the empty word $o$, the root. Prepending $(b,n)$ to $x$ gives the
child $x_{b,n}$. For each $x$ and $b\in\{0,1\}$ form the block
$$
B(x,b)=\{x\}\cup\{x_{b,n}:n\in\mathbb N\}.
$$
The children in one block are called siblings. Each point other than
$o$ belongs as a child to exactly one block.

A set $U$ is open if, for every block it meets, it contains all but
finitely many children in that block. Equivalently, the trace of $U$
on each block is open in the cofinite topology. These conditions are
preserved by arbitrary unions and finite intersections.

## Description

The two blocks at each point allow a [regular open neighbourhood](semiregular.md)
of a child to omit its parent. Such neighbourhoods can be chosen
[connected](locally-connected.md). The tree is
[metacompact](metacompact.md), but a cover omitting successive
tails of a sequence of grandchildren witnesses failure of
[countable paracompactness](countably-paracompact.md).
