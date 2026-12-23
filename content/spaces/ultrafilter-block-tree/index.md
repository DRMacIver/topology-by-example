---
name: Tree of ultrafilter blocks
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.UltrafilterBlockTree.Space
  module: TopologyByExample.Spaces.UltrafilterBlockTree
forms:
  subject: the tree of ultrafilter blocks
---
## Definition

As in the [tree of cofinite blocks](../cofinite-tree/index.md), take
all finite words over $\{0,1\}\times\mathbb N$ with root the empty
word $o$. Write $x_{b,n}$ for the child obtained by prepending $(b,n)$
to $x$. For each $x$ and $b\in\{0,1\}$ the block
$$
B(x,b)=\{x\}\cup\{x_{b,n}:n\in\mathbb N\}
$$
consists of a parent and a group of siblings.

Fix a free ultrafilter $\mathcal F$ on $\mathbb N$. A set $U$ is open
if, for every block $B(x,b)$ meeting $U$, the set of indices
$\{n:x_{b,n}\in U\}$ belongs to $\mathcal F$. The filter laws ensure
that arbitrary unions and finite intersections of open sets are open.

## Description

The tree is [connected](connected.md) and
[locally connected](locally-connected.md). Yet
[every compact subset is finite](anticompact.md), so
[every convergent sequence is eventually constant](../../theorems/anticompact-t1-implies-sequentially-discrete.md).
