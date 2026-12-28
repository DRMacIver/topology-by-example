---
name: Lower tubes over the real sequences
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.LowerTubes.Space
  module: TopologyByExample.Spaces.LowerTubes
forms:
  subject: the space of lower tubes over the real sequences
---
## Definition

Write $E=\mathbb R^{\mathbb N}$ with its
[product topology](../real-power/index.md). On $E\times\mathbb N$
take at $(x,n)$ the basic neighbourhoods
$$
\{(x,n)\}\cup\bigl(V\times[0,n)\bigr)
$$
for open neighbourhoods $V$ of $x$ in $E$. Intersections at the
same point use intersections of the sets $V$. At a point of
$V\times[0,n)$ the same $V$ gives a basic neighbourhood contained
in that product.

## Description

The space $X$ is [σ-discrete](sigma-discrete.md) and
[connected](connected.md). Its [countable power](powerfully-lindelof.md)
and [deleted square](lindelof-deleted-square.md) are Lindelöf. The
projection onto $E$ witnesses that $X$ is
[not projectively Menger](projectively-menger.md), and its first
real coordinate shows that $X$ is
[not strongly zero-dimensional](strongly-zero-dimensional.md).
