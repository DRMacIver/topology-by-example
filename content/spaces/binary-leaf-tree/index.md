---
name: Binary tree with countable deletions at the leaves
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.BinaryLeafTree
  module: TopologyByExample.Spaces.BinaryLeafTree
forms:
  subject: the binary tree with countable deletions at the leaves
---
## Definition

Write $r_n=1-1/(n+1)$ for $n\in\mathbb N$. A point $x$ consists of a
height $h(x)\in[0,1]$ and a bit $x_n\in\{0,1\}$ for each $n$ with
$r_n<h(x)$. The root has height zero, and the *leaves* are the points
of height one. Thus the branches split at the heights $r_n$.

A basic neighbourhood of $x$ is a *box* $B(x,a,b,F)$. Take real numbers
$a<h(x)<b$ and a countable set $F$ of leaves omitting $x$. The box consists
of all $y\notin F$ satisfying
$$
a<h(y)<b \qquad\text{and}\qquad y_n=x_n\text{ whenever }r_n\le a.
$$
Two boxes containing $z$ contain the box about $z$ obtained by intersecting
the height intervals and taking the union of the exceptional sets.

## Description

The tree is [connected by embedded arcs](embedded-arc-connected.md)
and [locally connected by embedded arcs](locally-embedded-arc-connected.md).
The points at rational heights below one form a
[countable dispersion set](has-countable-dispersion-set.md)
that is also [dense](separable.md). The tree is
[submetrizable](submetrizable.md) and
[hereditarily Lindelöf](hereditarily-lindelof.md),
yet [not semiregular](semiregular.md).

Every leaf lies in the closure of the other leaves, but every countable
set of leaves is closed. Thus the tree
[does not have countable tightness](countable-tightness.md).
